resource "kubernetes_daemonset" "fluentbit" {
  metadata {
    name      = "fluent-bit"
    namespace = kubernetes_namespace.logging.metadata[0].name
    labels    = { k8s-app = "fluent-bit" }
  }

  spec {
    selector {
      match_labels = { k8s-app = "fluent-bit" }
    }

    template {
      metadata { labels = { k8s-app = "fluent-bit" } }

      spec {
        service_account_name = kubernetes_service_account.fluentbit_logging.metadata[0].name

        container {
          name  = "fluent-bit"
          image = "fluent/fluent-bit:latest"

          env {
            name = "SPLUNK_HEC_TOKEN"
            value_from {
              secret_key_ref {
                name = kubernetes_secret.splunk_hec.metadata[0].name
                key  = "token"
              }
            }
          }

          volume_mount {
            name       = "varlog"
            mount_path = "/var/log"
          }

          volume_mount {
            name       = "config"
            mount_path = "/fluent-bit/etc/"
          }
        }

        volume {
          name = "varlog"
          host_path { path = "/var/log" }
        }

        volume {
          name = "config"
          config_map { name = kubernetes_config_map.fluentbit_config.metadata[0].name }
        }
      }
    }
  }
}