resource "kubernetes_config_map" "prometheus_web_config" {
  metadata {
    name      = "prometheus-web-config"
    namespace = kubernetes_namespace.monitoring.metadata[0].name
  }

  data = {
    "web-config.yml" = file("${path.module}/web-config.yml")
  }
}
