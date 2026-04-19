variable "node_port" {
  description = "Exposed NodePort for the jenkins server"
  type        = string
  default     = "30777"
}

variable "git_username" {
  description = "Github username"
  type        = string
}

variable "git_password" {
  description = "Github password test"
  type        = string
}

variable "git_webhook_token" {
  description = "Github webhook token"
  type        = string
}

variable "terraform_rc" {
  description = "Terraform Cloud credentials"
  type        = string
}

variable "kube_cert" {
  description = "Kubernetes cert"
  type        = string
}

variable "docker_secret" {
  description = "Docker secret file"
  type        = string
}

variable "kube_config" {
  description = "Kube config file"
  type        = string
}

variable "using_namespace" {
  description = "Namespace used"
  type        = string
  default     = "jenkins"
}

variable "jenkins_admin_password" {
  description = "Password for jenkins server"
  type        = string
}

variable "grafana_user" {
  description = "Grafana username test"
  type        = string
}

variable "grafana_password" {
  description = "Grafana password"
  type        = string
  sensitive   = true
}

variable "prometheus_user" {
  description = "Prometheus basic auth username"
  type        = string
}

variable "prometheus_password" {
  description = "Prometheus basic auth password"
  type        = string
  sensitive   = true
}
