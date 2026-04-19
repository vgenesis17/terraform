resource "kubernetes_service" "task-tracker_svc_stable" {
  metadata {
    name      = "task-tracker-svc-stable"
    namespace = var.namespace

    labels = {
      app = "task-tracker-svc"
    }
  }
  lifecycle {
    create_before_destroy = true
   
        }
  spec {
    port {
      name        = "ttp-ttyd"
      protocol    = "TCP"
      port        = 5000
      target_port = "5000"
      node_port   = 30081
    }

    selector = {
      app     = "task-tracker-app"
    }

    type = "NodePort"
  }
}
