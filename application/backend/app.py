from flask import Flask, request, jsonify
from flask_cors import CORS
from prometheus_client import (
    Counter,
    Gauge,
    Histogram,
    generate_latest,
    CONTENT_TYPE_LATEST,
    start_http_server
)
import uuid
import json
import os
import time

# --- File Storage ---
TASKS_FILE = './data/tasks.json'

# --- Flask App Setup ---
app = Flask(__name__, static_folder="../frontend", static_url_path="/")
CORS(app)

# --- Prometheus Metrics ---
tasks_created_total = Counter(
    'tasks_created_total', 'Total number of tasks created.'
)

tasks_gauge = Gauge(
    'tasks_gauge', 'Current number of tasks in the system.'
)

http_requests_total = Counter(
    'http_requests_total', 'Total HTTP requests to the application.', ['method', 'status']
)

request_latency = Histogram(
    'http_request_duration_seconds',
    'Histogram of request latency (seconds)',
    ['endpoint', 'method']
)

tasks_by_priority = Gauge(
    'tasks_by_priority', 'Number of tasks by priority.', ['priority']
)

app_errors_total = Counter(
    'app_errors_total', 'Number of application errors.', ['type']
)

# Pod info (for Grafana multi-pod dashboards)
POD_NAME = os.getenv("POD_NAME", "unknown")
NAMESPACE = os.getenv("POD_NAMESPACE", "unknown")

pod_info = Gauge("pod_info", "Pod identity info", ["pod", "namespace"])
pod_info.labels(pod=POD_NAME, namespace=NAMESPACE).set(1)

# Start Prometheus metrics server
start_http_server(8000)

# --- Middleware for Metrics ---
@app.before_request
def before_request_metrics():
    request.start_time = time.time()

@app.after_request
def after_request_metrics(response):
    # Request + Status tracking
    http_requests_total.labels(
        method=request.method,
        status=response.status_code
    ).inc()

    # Latency histogram
    if hasattr(request, "start_time"):
        duration = time.time() - request.start_time
        request_latency.labels(
            endpoint=request.path,
            method=request.method
        ).observe(duration)

    return response

# --- Utility Functions ---
def load_tasks():
    if os.path.exists(TASKS_FILE):
        try:
            with open(TASKS_FILE, 'r') as f:
                tasks = json.load(f)
                tasks_gauge.set(len(tasks))
                update_tasks_by_priority(tasks)
                return tasks
        except json.JSONDecodeError:
            app.logger.error("Invalid JSON in tasks file, resetting to empty list.")
            tasks_gauge.set(0)
            reset_task_priorities()
            return []
    tasks_gauge.set(0)
    reset_task_priorities()
    return []

def save_tasks(tasks_list):
    os.makedirs(os.path.dirname(TASKS_FILE), exist_ok=True)
    with open(TASKS_FILE, 'w') as f:
        json.dump(tasks_list, f, indent=4)
    update_tasks_by_priority(tasks_list)

def update_tasks_by_priority(tasks):
    priorities = {"low": 0, "medium": 0, "high": 0}
    for t in tasks:
        if t.get('priority') in priorities:
            priorities[t['priority']] += 1
    for p, count in priorities.items():
        tasks_by_priority.labels(priority=p).set(count)

def reset_task_priorities():
    for p in ["low", "medium", "high"]:
        tasks_by_priority.labels(priority=p).set(0)

# --- Routes ---
@app.route('/')
def index():
    return app.send_static_file("index.html")

@app.route('/healthz')
def healthz():
    return jsonify({"status": "ok"}), 200

@app.route('/tasks', methods=['POST'])
def create_task():
    data = request.json
    if not data or 'title' not in data or not data['title'].strip():
        app_errors_total.labels(type="invalid_request").inc()
        return jsonify({"error": "Title cannot be empty"}), 400

    priority = data.get('priority', 'medium').lower()
    if priority not in ['low', 'medium', 'high']:
        app_errors_total.labels(type="invalid_priority").inc()
        return jsonify({"error": "Priority must be low, medium, or high"}), 400

    tasks = load_tasks()
    new_task = {
        'id': str(uuid.uuid4()),
        'title': data['title'].strip(),
        'completed': False,
        'priority': priority,
        'due_date': data.get('due_date', ''),
        'tags': data.get('tags', []),
        'notes': data.get('notes', '')
    }
    tasks.append(new_task)
    save_tasks(tasks)

    tasks_created_total.inc()
    tasks_gauge.inc()

    app.logger.info(json.dumps({"event": "task_created", "task": new_task}))
    return jsonify(new_task), 201

@app.route('/tasks/<task_id>', methods=['PUT'])
def update_task(task_id):
    data = request.json
    if not data or 'completed' not in data:
        app_errors_total.labels(type="invalid_request").inc()
        return jsonify({"error": "Missing 'completed' in request body"}), 400

    tasks = load_tasks()
    for task in tasks:
        if task['id'] == task_id:
            task['completed'] = data['completed']
            task['title'] = data.get('title', task['title'])
            task['priority'] = data.get('priority', task['priority'])
            task['due_date'] = data.get('due_date', task['due_date'])
            task['tags'] = data.get('tags', task['tags'])
            task['notes'] = data.get('notes', task['notes'])
            save_tasks(tasks)
            app.logger.info(json.dumps({"event": "task_updated", "task": task}))
            return jsonify(task), 200

    app_errors_total.labels(type="task_not_found").inc()
    return jsonify({"error": "Task not found"}), 404

@app.route('/tasks/<task_id>', methods=['DELETE'])
def delete_task(task_id):
    tasks = load_tasks()
    initial_count = len(tasks)
    tasks = [task for task in tasks if task['id'] != task_id]

    if len(tasks) < initial_count:
        save_tasks(tasks)
        tasks_gauge.dec()
        app.logger.info(json.dumps({"event": "task_deleted", "task_id": task_id}))
        return jsonify({"result": "Task deleted"}), 200

    app_errors_total.labels(type="task_not_found").inc()
    return jsonify({"error": "Task not found"}), 404

@app.route('/tasks', methods=['GET'])
def get_tasks():
    try:
        tasks = load_tasks()
        tasks = [t for t in tasks if t.get('priority') in ['low', 'medium', 'high']]
        return jsonify({"tasks": tasks})
    except Exception as e:
        app_errors_total.labels(type="load_tasks_error").inc()
        app.logger.error(f"Error loading tasks: {e}")
        return jsonify({"tasks": []})

@app.route('/metrics')
def metrics():
    return generate_latest(), 200, {"Content-Type": CONTENT_TYPE_LATEST}

# --- Error Handlers ---
@app.errorhandler(500)
def handle_500(error):
    app_errors_total.labels(type="internal").inc()
    return jsonify({"error": "Internal Server Error"}), 500

@app.errorhandler(404)
def handle_404(error):
    app_errors_total.labels(type="not_found").inc()
    return jsonify({"error": "Not Found"}), 404

# --- Entry Point ---
if __name__ == '__main__':
    os.makedirs(os.path.dirname(TASKS_FILE), exist_ok=True)
    app.run(host='0.0.0.0', port=5000)
