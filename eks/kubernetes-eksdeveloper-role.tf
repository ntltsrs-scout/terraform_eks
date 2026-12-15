resource "kubernetes_role_v1" "eks_developer_role" {
  metadata {
    name      = "${local.owner}-eksdeveloper-role"
    namespace = kubernetes_namespace_v1.dev_namespace.metadata[0].name
  }

  rule {
    api_groups = ["", "apps", "extensions"]
    resources  = ["*"]
    verbs      = ["*"]
  }
}

resource "kubernetes_role_binding_v1" "eks_developer_role_binding" {
  metadata {
    name      = "${local.owner}-eksdeveloper-role-binding"
    namespace = kubernetes_namespace_v1.dev_namespace.metadata[0].name
  }

  role_ref {
    api_group = "rbac.authorization.k8s.io"
    kind      = "Role"
    name      = kubernetes_role_v1.eks_developer_role.metadata[0].name
  }

  subject {
    kind      = "Group"
    name      = aws_iam_group.eks_developer_group.name
    api_group = "rbac.authorization.k8s.io"
  }
}