
resource "kubernetes_service_v1" "node_port_service" {
  metadata {
    name = "myapp1-nodeport-service"
  }
  spec {
    selector = {
      app = kubernetes_deployment_v1.myapp1.spec[0].template[0].metadata[0].labels["app"]
    }
    session_affinity = "ClientIP"
    port {
      name        = "http"  
      port        = 80
      target_port = 80
      node_port   = 30080
    }

    type = "NodePort"
  }
}