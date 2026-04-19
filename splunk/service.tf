resource "kubernetes_service" "splunk" {
  metadata {
    name      = "splunk"
    namespace = kubernetes_namespace.logging.metadata[0].name
  }

  spec {
    selector = { app = kubernetes_deployment.splunk.metadata[0].labels["app"] }

    port {
      port        = 8000
      target_port = 8000
      name        = "web"
      node_port   = 30080
    }

    port {
      port        = 8088
      target_port = 8088
      name        = "hec"
      node_port   = 30089
    }

    type = "NodePort"
  }
}


