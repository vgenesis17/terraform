# Grafana Monitoring Dashboards

This section deploys Grafana on Kubernetes with preconfigured dashboards connected to Prometheus.

![grafana_workflow.png](images/grafana_workflow.png)

---

## Accessing Grafana

1. Grafana will be exposed via a NodePort:
    
    ```
    http://<NODE_IP>:32000
    ```
    
    Replace `<NODE_IP>` with a node’s external IP.
    
2. Once logged in, go to the **Dashboards** section in Grafana.
    
    Two dashboards are automatically provisioned:
    
    - Application Metrics
    - Infrastructure / Pod Health

---

## Dashboards Overview

### 1. Application Metrics Dashboard

Focus: Application availability, reliability, and performance.

**Panels:**

- **Application Availability** – Confirms pods are running and responsive.
- **HTTP Request Rate** – Tracks requests per second per instance.
- **p95 HTTP Latency** – Shows the 95th percentile response times (in ms).
- **Pod Restarts** – Flags unstable workloads that are restarting.
- **HTTP Error Rate** – Percentage of 4xx and 5xx errors out of total requests.

**Use Cases:**

- *Is the application available?*
- *How fast is it responding?*
- *Are users experiencing errors?*

---

### 2. Infrastructure / Pod Health Dashboard

Focus: Cluster resource utilization and workload status.

**Panels:**

- **Running Pods** – Number of active pods across namespaces.
- **Pending Pods** – Pods waiting for resources or scheduling.
- **Node Status** – Displays which nodes are Ready or Not Ready.
- **CPU Usage per Node** – Real-time CPU usage percentage.
- **Disk Usage per Node** – Filesystem usage by node (percentage).
- **Memory Usage per Node** – Memory consumption across nodes.

**Use Cases:**

- *Is the cluster healthy?*
- *Do I have enough resources for workloads?*
- *Which node is under resource pressure?*