resource "kubernetes_service_v1" "myapp3_nodeport_service" {
  metadata {
    name = "myapp3-nginx-nodeport-service"
    labels = {
      app = "myapp3-nginx"
    }
    annotations = {
      "alb.ingress.kubernetes.io/healthcheck-path" = "/app3/index.html"
    }
  }

  spec {
    selector = {
      app = kubernetes_deployment_v1.myapp3_deployment.spec[0].selector[0].match_labels.app
    }

    port {
      name        = "http"
      port        = 80
      target_port = 80
    }

    type = "NodePort"
  }
}