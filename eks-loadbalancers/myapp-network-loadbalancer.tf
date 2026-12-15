resource "kubernetes_service_v1" "nlb_service" {
  metadata {
    name = "myapp1-nlb-service"
    annotations = {
      "service.beta.kubernetes.io/aws-load-balancer-type" = "nlb"
    }
  }
  spec {
    selector = {
      app = kubernetes_deployment_v1.myapp1.spec[0].template[0].metadata[0].labels["app"]
    }
    session_affinity = "None"
    port {
      name        = "http"
      port        = 80
      target_port = 80
    }

    type = "LoadBalancer"
  }
}