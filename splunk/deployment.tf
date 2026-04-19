resource "kubernetes_deployment" "splunk" {
  metadata {
    name      = "splunk"
    namespace = kubernetes_namespace.logging.metadata[0].name
    labels    = { app = "splunk" }
  }

  spec {
    replicas = 1

    selector {
      match_labels = { app = "splunk" }
    }

    template {
      metadata { labels = { app = "splunk" } }

      spec {

        container {
          name  = "splunk"
          image = "splunk/splunk:9.3"

          env {
            name  = "SPLUNK_START_ARGS"
            value = "--accept-license"
          }

          env {
            name  = "SPLUNK_GENERAL_TERMS"
            value = "--accept-sgt-current-at-splunk-com"
          }
          env {
            name  = "SPLUNK_PASSWORD"
            value = "Adm!n123"
          }

          env {
            name  = "SPLUNK_ENABLE_HEC"
            value = "true"
          }

          env {
            name = "SPLUNK_HEC_TOKEN"
            value_from {
              secret_key_ref {
                name = kubernetes_secret.splunk_hec.metadata[0].name
                key  = "token"
              }
            }
          }

          port {
            container_port = 8000
            name           = "web"
          }

          port {
            container_port = 8088
            name           = "hec"
          }

          resources {
            requests = { cpu = "500m", memory = "1Gi" }
            limits   = { cpu = "1", memory = "2Gi" }
          }

          volume_mount {
            name       = "splunk-storage"
            mount_path = "/opt/splunk/var"
          }
        }

          volume {
            name = "splunk-storage"
            persistent_volume_claim {
                claim_name = kubernetes_persistent_volume_claim.splunk_pvc.metadata[0].name
          }
        }

      }
    }
  }
}