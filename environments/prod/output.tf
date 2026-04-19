output "namespace" {
  description = "Namespace for production workloads"
  value = kubernetes_namespace.task_tracker.metadata[0].name
}

output "pv_name" {
  description = " Persistent Volume name"
  value = kubernetes_persistent_volume.task_tracker_pv.metadata[0].name
}
output "pv_capacity" {
  description = " Persistent Volume capacity"
  value = kubernetes_persistent_volume.task_tracker_pv.spec[0].capacity["storage"]
}


output "pvc_name" {
  description = " Persistent Volume Claim name"
  value = kubernetes_persistent_volume_claim.task_tracker_pvc.metadata[0].name
}

output "pvc_capacity" {
  description = " Persistent Volume Claim capacity"
  value = kubernetes_persistent_volume_claim.task_tracker_pvc.spec[0].resources[0].requests["storage"]
}

output "deployment_name_stable" {
  description = "Stable deployment name"
  value = kubernetes_deployment.task_tracker_deployment_stable.metadata[0].name

}
output "deployment_name_canary" {
  description = "Canary deployment name"
  value = kubernetes_deployment.task_tracker_deployment_canary.metadata[0].name
}

output "image" {
  description = "Docker image used in the deployments"
  value = var.image
}


output "replicas_stable" {
  description = "Number of replicas for stable deployment"
  value = var.replicas_stable
}
output "replicas_canary" {
  description = "Number of replicas for canary deployment"
  value = var.replicas_canary
}


output "service_name_stable" {
  description = "Service name for stable deployment"
  value = kubernetes_service.task-tracker_svc_stable.metadata[0].name
}
output "service_namespace_stable" {
  description = "Namespace for stable service"
  value = kubernetes_service.task-tracker_svc_stable.metadata[0].namespace
}