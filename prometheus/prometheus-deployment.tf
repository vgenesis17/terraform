resource "kubernetes_deployment" "prometheus" {
  metadata {
    name      = "prometheus"
    namespace = kubernetes_namespace.monitoring.metadata[0].name
    labels = {
      app = "prometheus"
    }
    annotations = {
      "prometheus.io/scrape" = "true"
      "prometheus.io/port"   = "9000"
      "prometheus.io/path"   = "/metrics"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "prometheus"
      }
    }

    template {
      metadata {
        labels = {
          app = "prometheus"
        }
      }

      spec {
        container {
          name  = "prometheus"
          image = "prom/prometheus:latest"

          args = [
            "--config.file=/etc/prometheus/prometheus.yml",
            "--storage.tsdb.path=/prometheus",
            "--web.console.libraries=/usr/share/prometheus/console_libraries",
            "--web.console.templates=/usr/share/prometheus/consoles",
            "--web.config.file=/etc/prometheus/web-config.yml"
          ]

          port {
            container_port = 9090
          }


          # Prometheus main config
          volume_mount {
            name       = "prometheus-config"
            mount_path = "/etc/prometheus/prometheus.yml"
            sub_path   = "prometheus.yml"
          }

          # Rules
          volume_mount {
            name       = "prometheus-rules"
            mount_path = "/etc/prometheus/rules.yml"
            sub_path   = "rules.yml"
          }

          volume_mount {
            name       = "web-config"
            mount_path = "/etc/prometheus/web-config.yml"
            sub_path   = "web-config.yml"
          }


        }

        volume {
          name = "web-config"
          config_map {
            name = kubernetes_config_map.prometheus_web_config.metadata[0].name
            items {
              key  = "web-config.yml"
              path = "web-config.yml"
            }
          }
        }

        # Rules volume
        volume {
          name = "prometheus-rules"
          config_map {
            name = kubernetes_config_map.prometheus_rules.metadata[0].name
            items {
              key  = "rules.yml"
              path = "rules.yml"
            }
          }
        }

        volume {
          name = "prometheus-config"
          config_map {
            name = kubernetes_config_map.prometheus_config.metadata[0].name
          }
        }

      }
    }
  }
}
