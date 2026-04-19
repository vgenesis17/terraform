terraform {
  # Synchronized remote state management using Terraform Cloud
  # backend "remote" {
  #   organization = "the-a-team-case-study"
  #   workspaces {
  #     name = "case-study-app-prod"
  #   }
  # }
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "2.38.0"
    }
  }
}

provider "kubernetes" {
  # Configuration options
  config_path    = var.kube_config
}
