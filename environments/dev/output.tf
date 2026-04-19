output "namespace" {
  description = "Namespace for production workloads"
  value = kubernetes_namespace.task_tracker.metadata[0].name
}


output "pvc_name" {
  description = " Persistent Volume Claim name"
  value = kubernetes_persistent_volume_claim.task_tracker_pvc_dev.metadata[0].name
}

output "deployment_name_stable" {
  description = "Stable deployment name"
  value = kubernetes_deployment.task_tracker_deployment_stable.metadata[0].name

}


output "image" {
  description = "Docker image used in the deployments"
  value = var.image
}


output "replicas_stable" {
  description = "Number of replicas for stable deployment"
  value = var.replicas_stable
}



output "service_name_stable" {
  description = "Service name for stable deployment"
  value = kubernetes_service.task-tracker_svc_stable.metadata[0].name
}
output "service_namespace_stable" {
  description = "Namespace for stable service"
  value = kubernetes_service.task-tracker_svc_stable.metadata[0].namespace
}