terraform {
  # Synchronized remote state management using Terraform Cloud
  # backend "remote" {
  #   organization = "the-a-team-case-study"
  #   workspaces {
  #     name = "case-study-prometheus"
  #   }
  # }
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = ">= 2.18.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
  }
}

# --- Kubernetes Provider ---
provider "kubernetes" {
  config_path = var.kube_config
}

# --- Helm Provider ---
provider "helm" {
  kubernetes {
    config_path = var.kube_config
  }
}

# --- Monitoring Namespace ---
resource "kubernetes_namespace" "monitoring" {
  metadata {
    name = "monitoring"
  }

  lifecycle {
    create_before_destroy = true
  }
}
