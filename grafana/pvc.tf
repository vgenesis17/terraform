resource "kubernetes_persistent_volume_claim" "grafana_pvc" {
  metadata {
    name      = "grafana-pvc"
    namespace = kubernetes_namespace.grafana.metadata[0].name
  }

  spec {
    access_modes       = ["ReadWriteOnce"]
    storage_class_name = "linode-block-storage-retain"

    resources {
      requests = {
        storage = "2Gi"
      }
    }
  }
}
