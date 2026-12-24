resource "kubernetes_service_v1" "myapp1_nodeport_service" {
  metadata {
    name = "myapp1-nginx-nodeport-service"
    labels = {
      app = "myapp1-nginx"
    }
    annotations = {
      "alb.ingress.kubernetes.io/healthcheck-path" = "/app1/index.html"
    }
  }

  spec {
    selector = {
      app = kubernetes_deployment_v1.myapp1_deployment.spec[0].selector[0].match_labels.app
    }

    port {
      name        = "http"
      port        = 80
      target_port = 80
    }

    type = "NodePort"
  }
}