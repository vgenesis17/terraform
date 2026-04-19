variable "grafana_user" {
  description = "Grafana username"
  type        = string
}

variable "grafana_password" {
  description = "Grafana password"
  type        = string
  sensitive   = true
}

variable "kube_config" {
  description = "Kube config location"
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