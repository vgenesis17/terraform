resource "kubernetes_persistent_volume_claim" "splunk_pvc" {
  metadata {
    name      = "splunk-pvc"
    namespace = kubernetes_namespace.logging.metadata[0].name
  }

  spec {
    access_modes = ["ReadWriteOnce"]

    resources {
      requests = {
        storage = "1Gi"
      }
    }
    storage_class_name = "linode-block-storage-retain"

  }
}