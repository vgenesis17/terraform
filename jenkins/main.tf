# Define required providers and set up a state-tracking resource
terraform {
  # Synchronized remote state management using Terraform Cloud
  backend "remote" {
    organization = "the-a-team-case-study"
    workspaces {
      name = "case-study-jenkins"
    }
  }
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
  }
}

provider "kubernetes" {
  config_path = var.kube_config
}

provider "helm" {
  kubernetes {
    config_path = var.kube_config
  }
}

resource "kubernetes_namespace" "jenkins_ns" {
  metadata {
    name = var.using_namespace
  }
}

# Kube cert
resource "kubernetes_secret" "kube_cert" {
  metadata {
    name      = "kube-cert"
    namespace = var.using_namespace
  }

  data = {
    "KUBE_CERT" = var.kube_cert
  }
}

# Jenkins admin password
resource "kubernetes_secret" "jenkins_pass" {
  metadata {
    name      = "jenkins-admin-password"
    namespace = var.using_namespace
  }

  data = {
    "password" = var.jenkins_admin_password
  }
}

# Git credentials
resource "kubernetes_secret" "git_cred" {
  metadata {
    name      = "git-secret"
    namespace = var.using_namespace
  }

  data = {
    "GIT_USERNAME"      = var.git_username
    "GIT_PASSWORD"      = var.git_password
    "GIT_WEBHOOK_TOKEN" = var.git_webhook_token
  }
}

# Kube config
resource "kubernetes_secret" "kube_config" {
  metadata {
    name      = "kube-config"
    namespace = var.using_namespace
  }

  data = {
    "config" = file(var.kube_config)
  }
}

# Terraform secret used to synchronize the state in the remote
resource "kubernetes_secret" "terraform_cred" {
  metadata {
    name      = "terraform-secret"
    namespace = var.using_namespace
  }

  data = {
    ".terraformrc" = file(var.terraform_rc)
  }
}

# Docker secret to mount in one of the containers of jenkins build agent for building and pushig images
resource "kubernetes_secret" "docker_cred" {
  metadata {
    name      = "docker-secret"
    namespace = var.using_namespace
  }

  data = {
    "config.json" = file(var.docker_secret)
  }

  type = "Opaque"
}

# Grafana credentials
resource "kubernetes_secret" "grafana_cred" {
  metadata {
    name      = "grafana-secret"
    namespace = var.using_namespace
  }

  data = {
    "GRAFANA_USER"        = var.grafana_user
    "GRAFANA_PASSWORD"    = var.grafana_password
    "PROMETHEUS_USER"     = var.prometheus_user
    "PROMETHEUS_PASSWORD" = var.prometheus_password
  }
}

# Service account for jenkins to interact with the kubernetes cluster
resource "kubernetes_service_account" "jenkins_serviceaccount" {
  metadata {
    name      = "jenkins-cluster"
    namespace = var.using_namespace
  }
}

# Bind jenkins service account to clusterrolebinding for appropriate permissions when interacting with the cluster
resource "kubernetes_cluster_role_binding" "jenkins_clusterrole" {
  metadata {
    name = "jenkins-cluster-binding"
  }
  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = "cluster-admin"
  }
  subject {
    kind      = "ServiceAccount"
    name      = "jenkins-cluster"
    namespace = var.using_namespace
  }
}

resource "helm_release" "jenkins" {
  depends_on = [
    kubernetes_namespace.jenkins_ns,
    kubernetes_secret.kube_cert,
    kubernetes_secret.jenkins_pass,
    kubernetes_secret.git_cred,
    kubernetes_secret.kube_config,
    kubernetes_secret.terraform_cred,
    kubernetes_secret.docker_cred,
    kubernetes_secret.grafana_cred,
  ]
  name       = "jenkins"
  repository = "https://charts.jenkins.io"
  chart      = "jenkins"
  version    = "5.8.90"
  namespace  = var.using_namespace

  values = [
    file("values.yaml"), # Path to the jenkins helm chart values file
  ]

  set {
    name  = "controller.nodePort"
    value = var.node_port
  }

  # Use set_sensitive for secret values
  set_sensitive {
    name  = "controller.admin.password"
    value = var.jenkins_admin_password
  }
}
