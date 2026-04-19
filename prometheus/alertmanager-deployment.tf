resource "kubernetes_deployment" "alertmanager" {
  metadata {
    name      = "alertmanager"
    namespace = "monitoring"
    labels = {
      app = "alertmanager"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "alertmanager"
      }
    }

    template {
      metadata {
        labels = {
          app = "alertmanager"
        }
      }

      spec {
        container {
          name  = "alertmanager"
          image = "quay.io/prometheus/alertmanager:latest"

          args = [
            "--config.file=/etc/alertmanager/alertmanager.yml",
            "--storage.path=/alertmanager"
          ]

          port {
            container_port = 9093
          }

          volume_mount {
            name       = "alertmanager-config"
            mount_path = "/etc/alertmanager/"
          }
        }

        volume {
          name = "alertmanager-config"
          config_map {
            name = kubernetes_config_map.alertmanager_config.metadata[0].name
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "alertmanager" {
  metadata {
    name      = "alertmanager-svc"
    namespace = "monitoring"
    labels = {
      app = "alertmanager"
    }
  }

  spec {
    type = "NodePort"

    selector = {
      app = "alertmanager"
    }

    port {
      name        = "http"
      protocol    = "TCP"
      port        = 9093
      target_port = 9093

      node_port = 30896
    }
  }
}
