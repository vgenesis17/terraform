variable "namespace" {
  type    = string
  default = "task-tracker-dev"
}

variable "image" {
  type    = string
  default = "darkmeow/task-tracker:latest"
}
variable "deployment_name_stable_dev" {
  type    = string
  default = "task-tracker-dev"
} 

variable "deployment_name_stable" {
  type    = string
  default = "task-tracker-dev"
} 




variable "replicas_stable" {
  type    = number
  default = 1
}

variable "kube_config" {
  description = "Path to the kubeconfig file"
  type        = string
}