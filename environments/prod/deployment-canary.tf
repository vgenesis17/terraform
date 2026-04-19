resource "kubernetes_deployment" "task_tracker_deployment_canary" {
  metadata {
    name      =  var.deployment_name_canary
    namespace = var.namespace

    labels = {
      app = "task-tracker-app"
    }
    annotations = {
          "prometheus.io/scrape" = "true"
          "prometheus.io/port"   = "8000"   
          "prometheus.io/path"   = "/metrics"
    }
  }
  lifecycle {
    create_before_destroy = true
 
        }

  spec {
    replicas = var.replicas_canary

    selector {
      match_labels = {
        app     = "task-tracker-app"
        version = "canary"
      }
    }

    template {
      metadata {
        labels = {
          app     = "task-tracker-app"
          version = "canary"
        }
      }

      spec {
        volume {
          name = "data"

          persistent_volume_claim {
            claim_name = "task-tracker-pvc"
          }
        }
     
        container {
          name  = "task-tracker"
          image = var.image

          port {
            container_port = 5000
          }

          volume_mount {
            name       = "data"
            mount_path = "/app/data"
          }

          image_pull_policy = "Always"
        }
      }
    }
  }
}