resource "grafana_data_source" "prometheus" {
  depends_on = [kubernetes_deployment.grafana]

  type        = "prometheus"
  name        = "Prometheus"
  uid         = "prometheus-ds"
  url         = "http://172.104.35.231:30895"
  access_mode = "proxy"
  is_default  = true

  basic_auth_enabled  = true
  basic_auth_username = var.prometheus_user

  secure_json_data_encoded = jsonencode({
    authType          = "default"
    basicAuthPassword = var.prometheus_password
  })
}
