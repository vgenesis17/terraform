resource "grafana_dashboard" "application" {
  depends_on  = [kubernetes_deployment.grafana]
  config_json = file("${path.module}/dashboards/application.json")
}

resource "grafana_dashboard" "infrastructure" {
  depends_on  = [kubernetes_deployment.grafana]
  config_json = file("${path.module}/dashboards/infrastructure.json")
}