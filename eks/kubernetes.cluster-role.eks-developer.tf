resource "kubernetes_cluster_role_v1" "eksdeveloper_clusterrole" {
    metadata {
        name = "${local.owner}-eksdeveloper-clusterrole"
    }
    
    rule {
        api_groups = ["*"]
        resources  = ["*"]
        verbs      = ["get", "list", "watch"]
    }
}

resource "kubernetes_cluster_role_binding_v1" "eksdeveloper_clusterrolebinding" {
    metadata {
        name = "${local.owner}-eksdeveloper-clusterrolebinding"
    }

    role_ref {
        api_group = "rbac.authorization.k8s.io"
        kind      = "ClusterRole"
        name      = kubernetes_cluster_role_v1.eksdeveloper_clusterrole.metadata[0].name
    }

    subject {
        kind      = "User"
        name      = aws_iam_user.eks_developer_user.name
        api_group = "rbac.authorization.k8s.io"
    }
}