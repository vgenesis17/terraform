## Features

- Create, update, delete, and list tasks
- Task attributes: title, priority (low/medium/high), due date, tags, notes
- Stores tasks in `data/tasks.json` (auto-created if missing)
- Built-in **Prometheus metrics**:
    - HTTP request rate, latency, and error count
    - Number of tasks by priority
    - Task creation/deletion counters
- `/healthz` endpoint for liveness checks
- `/metrics` endpoint for Prometheus scraping

## Running Locally

### 1. Clone the repository

```bash
git clone https://github.com/opswerks-academy/i9b-iac.git
cd application
```

### 2. Install dependencies

```bash
pip install -r requirements.txt
```

### 3. Run the app

```bash
python backend/app.py
```

- Backend API: [http://localhost:5000](http://localhost:5000/)
- Frontend UI: [http://localhost:5000](http://localhost:5000/)
- Health check: http://localhost:5000/healthz
- Metrics: http://localhost:8000/metrics

## Running with Docker

### 1. Build the image

```bash
docker build -t task-tracker .
```

### 2. Run the container

```bash
docker run --rm -d \
  -p 5000:5000 \
  -p 8000:8000 \
  -v $(pwd)/data:/app/data \
  task-tracker
```

- Visit: [http://localhost:5000](http://localhost:5000/)
- Prometheus metrics exposed at: http://localhost:8000/metrics

---

## API Endpoints

| Method | Endpoint | Description |
| --- | --- | --- |
| GET | `/tasks` | List all tasks |
| POST | `/tasks` | Create a new task |
| PUT | `/tasks/<task_id>` | Update a task |
| DELETE | `/tasks/<task_id>` | Delete a task |
| GET | `/healthz` | Health check |
| GET | `/metrics` | Prometheus metrics endpoint |

---

## Monitoring

The app exposes Prometheus-compatible metrics on port `8000`.

Metrics can be scraped with Prometheus and visualize in Grafana.

Example metrics:

- `http_requests_total` – count of HTTP requests by method and status
- `http_request_duration_seconds` – request latency histogram
- `tasks_gauge` – current number of tasks
- `tasks_by_priority` – breakdown by priority
- `app_errors_total` – categorized application errors