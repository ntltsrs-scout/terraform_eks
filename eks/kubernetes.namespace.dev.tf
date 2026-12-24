resource "kubernetes_namespace_v1" "dev_namespace" {
  metadata {
    name = "dev"
  }
}