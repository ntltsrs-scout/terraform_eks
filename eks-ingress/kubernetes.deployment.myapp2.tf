resource "kubernetes_deployment_v1" "myapp2_deployment" {
  metadata {
    name = "myapp2-nginx-deployment"
    labels = {
      app = "myapp2-nginx"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "myapp2-nginx"
      }
    }

    template {
      metadata {
        labels = {
          app = "myapp2-nginx"
        }
      }

      spec {
        container {
          name  = "myapp2-nginx"
          image = "nginx:latest"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}   