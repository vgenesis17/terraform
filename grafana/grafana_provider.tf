provider "grafana" {
  url  = "http://http://172.104.35.231:32000"
  auth = "${var.grafana_user}:${var.grafana_password}"
}