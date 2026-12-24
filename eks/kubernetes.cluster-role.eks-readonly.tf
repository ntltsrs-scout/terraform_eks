resource "kubernetes_cluster_role_v1" "eks_readonly_cluster_role" {
  metadata {
    name = "${local.owner}-eks-readonly-cluster-role"
  }

    rule {
        api_groups = [""]
        resources  = ["*"]
        verbs      = ["get", "list", "watch"]
    }
}

resource "kubernetes_cluster_role_binding_v1" "eks_readonly_cluster_role_binding" {
  metadata {
    name = "${local.owner}-eks-readonly-cluster-role-binding"
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "ClusterRole"
    name      = kubernetes_cluster_role_v1.eks_readonly_cluster_role.metadata[0].name
  }

  subject {
    kind      = "User"
    name      = aws_iam_user.eks_readonly_user.name
    api_group = "rbac.authorization.k8s.io"
  }
}