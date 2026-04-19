# resource "kubernetes_ingress_v1" "prometheus_ingress" {
#   metadata {
#     name      = "prometheus-ingress"
#     namespace = kubernetes_namespace.monitoring.metadata[0].name
#     annotations = {
#       "kubernetes.io/ingress.class"             = "nginx"
#       "nginx.ingress.kubernetes.io/auth-type"   = "basic"
#       "nginx.ingress.kubernetes.io/auth-secret" = "prometheus-basic-auth"
#       "nginx.ingress.kubernetes.io/auth-realm"  = "Authentication Required"
#     }
#   }

#   spec {
#     ingress_class_name = "nginx"

#     rule {
#       host = "prom.ateam"

#       http {
#         path {
#           path      = "/"
#           path_type = "Prefix"

#           backend {
#             service {
#               name = kubernetes_service.prometheus.metadata[0].name
#               port {
#                 number = 9090
#               }
#             }
#           }
#         }
#       }
#     }
#   }

# }