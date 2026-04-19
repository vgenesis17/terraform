resource "kubernetes_daemonset" "node_exporter" {
  metadata {
    name      = "node-exporter"
    namespace = "monitoring"
    labels = {
      app = "node-exporter"
    }
  }

  spec {
    selector {
      match_labels = {
        app = "node-exporter"
      }
    }

    template {
      metadata {
        labels = {
          app = "node-exporter"
        }
      }

      spec {
        container {
          name  = "node-exporter"
          image = "prom/node-exporter:v1.9.1"

          args = [
            "--path.rootfs=/host",
          ]

          port {
            container_port = 9100
            host_port      = 9100
          }

          volume_mount {
            mount_path = "/host"
            name       = "root"
            read_only  = true
          }
        }

        volume {
          name = "root"
          host_path {
            path = "/"
          }
        }
      }
    }
  }
}