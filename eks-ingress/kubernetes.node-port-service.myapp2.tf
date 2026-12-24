resource "kubernetes_service_v1" "myapp2_nodeport_service" {
  metadata {
    name = "myapp2-nginx-nodeport-service"
    labels = {
      app = "myapp2-nginx"
    }
    annotations = {
      "alb.ingress.kubernetes.io/healthcheck-path" = "/app2/index.html"
    }
  }

  spec {
    selector = {
      app = kubernetes_deployment_v1.myapp2_deployment.spec[0].selector[0].match_labels.app
    }

    port {
      name        = "http"
      port        = 80
      target_port = 80
    }

    type = "NodePort"
  }
}