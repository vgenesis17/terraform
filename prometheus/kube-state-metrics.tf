resource "helm_release" "kube_state_metrics" {
  name      = "kube-state-metrics"
  namespace = kubernetes_namespace.monitoring.metadata[0].name

  repository = "https://prometheus-community.github.io/helm-charts"
  chart      = "kube-state-metrics"
  version    = "6.3.0"

  values = [
    yamlencode({
      rbac = {
        create = true
      },
      service = {
        annotations = {
          "prometheus.io/scrape" = "true"
          "prometheus.io/port"   = "8080"
          "prometheus.io/path"   = "/metrics"
        }
      }
    })
  ]
}
