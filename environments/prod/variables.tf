variable "namespace" {
  type    = string
  default = "task-tracker-prod"
}

variable "image" {
  type    = string
  default = "darkmeow/task-tracker:late"
}

variable "image_canary" {
  type    = string
  default = "darkmeow/task-tracker:latest"
}

variable "deployment_name_stable" {
  type    = string
  default = "task-tracker-prod"
} 

variable "deployment_name_canary" {
  type    = string
  default = "task-tracker-canary-prod"
} 


variable "replicas_stable" {
  type    = number
  default = 4
}

variable "replicas_canary" {
  type    = number
  default = 0
}

variable "kube_config" {
  type    = string

}