resource "kubernetes_service" "prometheus" {
  metadata {
    name      = "prometheus-service"
    namespace = kubernetes_namespace.monitoring.metadata[0].name
  }

  spec {
    selector = {
      app = "prometheus"
    }

    port {
      port        = 9090
      target_port = 9090
      node_port   = 30895
    }

    type = "NodePort"
  }
}

resource "kubernetes_service" "node_exporter" {
  metadata {
    name      = "node-exporter-service"
    namespace = "monitoring"
    labels = {
      app = "node-exporter"
    }
  }

  spec {
    selector = {
      app = "node-exporter"
    }

    port {
      port        = 9100
      target_port = 9100
    }

    cluster_ip = "None"
  }
}