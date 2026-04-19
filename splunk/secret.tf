resource "random_password" "splunk_hec_token" {
  length           = 32
  special          = true
  override_special = "_%@"
}

resource "kubernetes_secret" "splunk_hec" {
  metadata {
    name      = "splunk-hec"
    namespace = kubernetes_namespace.logging.metadata[0].name
  }

  data = {
    token = random_password.splunk_hec_token.result
  }
}