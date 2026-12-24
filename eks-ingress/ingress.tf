// 	Defines HTTP routing rules
resource "kubernetes_ingress_v1" "ingress" {
  metadata {
    name = "${var.owner}-ingress"
    annotations = {
      "alb.ingress.kubernetes.io/load-balancer-name" = "${var.owner}-ingress"
      # Ingress Core Settings
      "alb.ingress.kubernetes.io/scheme" = "internet-facing"
      # Health Check Settings
      "alb.ingress.kubernetes.io/healthcheck-protocol" = "HTTP"
      "alb.ingress.kubernetes.io/healthcheck-port"     = "traffic-port"
      #Important Note:  Need to add health check path annotations in service level if we are planning to use multiple targets in a load balancer    
      "alb.ingress.kubernetes.io/healthcheck-interval-seconds" = 15
      "alb.ingress.kubernetes.io/healthcheck-timeout-seconds"  = 5
      "alb.ingress.kubernetes.io/success-codes"                = 200
      "alb.ingress.kubernetes.io/healthy-threshold-count"      = 2
      "alb.ingress.kubernetes.io/unhealthy-threshold-count"    = 2
      # "alb.ingress.kubernetes.io/certificate-arn" = "${aws_acm_certificate.acm_certificate.arn}"
      "alb.ingress.kubernetes.io/listen-ports" = jsonencode([{"HTTPS" = 443}, {"HTTP" = 80}])
      "alb.ingress.kubernetes.io/ssl-redirect" = 443
      "external-dns.kubernetes.io/hostname" = "default.${var.domain_name}"
      # "alb.ingress.kubernetes.io/transforms.myapp1-nginx-nodeport-service" = jsonencode([
      #   {
      #     type = "url-rewrite"
      #     urlRewriteConfig = {
      #       rewrites = [
      #         {
      #           regex   = "^/app1/(.*)$"
      #           replace = "/$1"
      #         }
      #       ]
      #     }
      #   }
      # ])
      # "alb.ingress.kubernetes.io/transforms.myapp2-nginx-nodeport-service" = jsonencode([
      #   {
      #     type = "url-rewrite"
      #     urlRewriteConfig = {
      #       rewrites = [
      #         {
      #           regex   = "^/app2/(.*)$"
      #           replace = "/$1"
      #         }
      #       ]
      #     }
      #   }
      # ])
      # "alb.ingress.kubernetes.io/transforms.myapp3-nginx-nodeport-service" = jsonencode([
      #   {
      #     type = "url-rewrite"
      #     urlRewriteConfig = {
      #       rewrites = [
      #         {
      #           regex   = "^/app3/(.*)$"
      #           replace = "/$1"
      #         }
      #       ]
      #     }
      #   }
      # ])
    }
  }

  spec {
    ingress_class_name = kubernetes_ingress_class_v1.ingress_class_default.metadata[0].name
    default_backend {
      service {
        name = kubernetes_service_v1.myapp1_nodeport_service.metadata[0].name
        port {
          number = 80
        }
      }
    }

    rule {
      host = "app1.${var.domain_name}"
      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = kubernetes_service_v1.myapp1_nodeport_service.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }
      }
    }

    rule {
      host = "app2.${var.domain_name}"
      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = kubernetes_service_v1.myapp2_nodeport_service.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
    rule {
      host = "app3.${var.domain_name}"
      http {
        path {
          path      = "/"
          path_type = "Prefix"
          backend {
            service {
              name = kubernetes_service_v1.myapp3_nodeport_service.metadata[0].name
              port {
                number = 80
              }
            }
          }
        }
      }
    }
  }
}