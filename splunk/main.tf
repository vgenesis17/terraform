terraform {
  # Synchronized remote state management using Terraform Cloud
  backend "remote" {
    organization = "the-a-team-case-study"
    workspaces {
      name = "case-study-splunk"
    }
  }
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.18.0"
    }
  }
}

provider "kubernetes" {
  config_path = var.kube_config
}
