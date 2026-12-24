resource "kubernetes_deployment_v1" "myapp3_deployment" {
  metadata {
    name = "myapp3-nginx-deployment"
    labels = {
      app = "myapp3-nginx"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "myapp3-nginx"
      }
    }

    template {
      metadata {
        labels = {
          app = "myapp3-nginx"
        }
      }

      spec {
        container {
          name  = "myapp3-nginx"
          image = "nginx:latest"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}   