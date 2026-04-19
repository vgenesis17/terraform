# Fluent Bit SA/Role/Binding for task-tracker-prod
resource "kubernetes_service_account" "fluentbit_task_tracker" {
  metadata {
    name      = "fluent-bit"
    namespace = "task-tracker-prod"
  }
}

resource "kubernetes_role" "fluentbit_task_tracker" {
  metadata {
    name      = "fluent-bit-role"
    namespace = "task-tracker-prod"
  }

  rule {
    api_groups = [""]
    resources  = ["pods", "namespaces"]
    verbs      = ["get", "list", "watch"]
  }
}

resource "kubernetes_role_binding" "fluentbit_task_tracker" {
  metadata {
    name      = "fluent-bit-rb"
    namespace = "task-tracker-prod"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.fluentbit_task_tracker.metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.fluentbit_logging.metadata[0].name
    namespace = kubernetes_namespace.logging.metadata[0].name
  }
}

# Fluent Bit SA/Role/Binding for logging namespace
resource "kubernetes_service_account" "fluentbit_logging" {
  metadata {
    name      = "fluent-bit-logging"
    namespace = kubernetes_namespace.logging.metadata[0].name
  }
}

resource "kubernetes_role" "fluentbit_logging" {
  metadata {
    name      = "fluent-bit-role"
    namespace = kubernetes_namespace.logging.metadata[0].name
  }

  rule {
    api_groups = [""]
    resources  = ["pods", "namespaces"]
    verbs      = ["get", "list", "watch"]
  }
}

resource "kubernetes_role_binding" "fluentbit_logging" {
  metadata {
    name      = "fluent-bit-rb"
    namespace = kubernetes_namespace.logging.metadata[0].name
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.fluentbit_logging.metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.fluentbit_logging.metadata[0].name
    namespace = kubernetes_namespace.logging.metadata[0].name
  }
}

resource "kubernetes_role_binding" "fluentbit_logging_to_task_tracker" {
  metadata {
    name      = "fluent-bit-logging-task-tracker"
    namespace = "task-tracker-prod"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role.fluentbit_task_tracker.metadata[0].name
  }

  subject {
    kind      = "ServiceAccount"
    name      = kubernetes_service_account.fluentbit_logging.metadata[0].name
    namespace = kubernetes_namespace.logging.metadata[0].name
  }
}