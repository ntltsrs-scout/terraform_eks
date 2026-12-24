resource "kubernetes_deployment_v1" "myapp1_deployment" {
  metadata {
    name = "myapp1-nginx-deployment"
    labels = {
      app = "myapp1-nginx"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "myapp1-nginx"
      }
    }

    template {
      metadata {
        labels = {
          app = "myapp1-nginx"
        }
      }

      spec {
        container {
          name  = "myapp1-nginx"
          image = "nginx:latest"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}   