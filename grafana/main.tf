terraform {
  # Synchronized remote state management using Terraform Cloud
  # backend "remote" {
  #   organization = "the-a-team-case-study"
  #   workspaces {
  #     name = "case-study-grafana"
  #   }
  # }
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.38.0"
    }
    grafana = {
      source  = "grafana/grafana"
      version = "3.1.0"
    }
    external = {
      source  = "hashicorp/external"
      version = "2.3.5"
    }
  }
}

provider "kubernetes" {
  config_path    = var.kube_config
}
