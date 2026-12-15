resource "kubernetes_ingress_v1" "ingress" {
  metadata {
    name = "ingress-basic-2"
    annotations = {
      "alb.ingress.kubernetes.io/load-balancer-name" = "ingress-basic-2"
      # Ingress Core Settings
      "alb.ingress.kubernetes.io/scheme" = "internet-facing"
      # Health Check Settings
      "alb.ingress.kubernetes.io/healthcheck-protocol" =  "HTTP"
      "alb.ingress.kubernetes.io/healthcheck-port" = "traffic-port"
      #Important Note:  Need to add health check path annotations in service level if we are planning to use multiple targets in a load balancer    
      "alb.ingress.kubernetes.io/healthcheck-path" =  "/index.html"
      "alb.ingress.kubernetes.io/healthcheck-interval-seconds" = 15
      "alb.ingress.kubernetes.io/healthcheck-timeout-seconds" = 5
      "alb.ingress.kubernetes.io/success-codes" = 200
      "alb.ingress.kubernetes.io/healthy-threshold-count" = 2
      "alb.ingress.kubernetes.io/unhealthy-threshold-count" = 2
    }
  }

  spec {
    ingress_class_name = "my-aws-ingress-class"
    default_backend {
      service {
        name = "hello-s"
        port {
          number = 80
        }
      }
    }
  }
}