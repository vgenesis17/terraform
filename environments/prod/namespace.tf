resource "kubernetes_namespace" "task_tracker" {
  metadata {
    name = var.namespace
  }
  lifecycle {
    create_before_destroy = true
}
}