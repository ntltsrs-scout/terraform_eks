data "aws_caller_identity" "current" {}

output "current_account_id" {
  value = data.aws_caller_identity.current.account_id
}

locals {
  configmap_users = [
    {
      userarn  = aws_iam_user.admin_user.arn
      username = aws_iam_user.admin_user.name
      groups   = ["system:masters"]
    },
    {
      userarn  = aws_iam_user.basic_user.arn
      username = aws_iam_user.basic_user.name
      groups   = ["system:masters"]
    }
  ]
  configmap_roles = [
    {
      rolearn  = aws_iam_role.eks_nodegroup_role.arn
      username = "system:node:{{EC2PrivateDNSName}}"
      groups   = ["system:bootstrappers", "system:nodes"]
    },
    {
      rolearn  = aws_iam_role.eks_admin_role.arn
      username = aws_iam_role.eks_admin_role.name
      groups   = ["system:masters"]
    },
    {
      rolearn  = aws_iam_role.eks_readonly_role.arn
      username = aws_iam_role.eks_readonly_role.name
      groups   = ["${kubernetes_cluster_role_binding_v1.eks_readonly_cluster_role_binding.subject[0].name}"]
    },
    {
      rolearn  = aws_iam_role.eks_developer_role.arn
      username = aws_iam_role.eks_developer_role.name
      groups   = ["${kubernetes_cluster_role_binding_v1.eksdeveloper_clusterrolebinding.subject[0].name}"]
    }
  ]
}


resource "kubernetes_config_map_v1" "aws_auth" {
  metadata {
    name      = "aws-auth"
    namespace = "kube-system"
  }
  depends_on = [
    aws_eks_cluster.eks_cluster,
    kubernetes_cluster_role_binding_v1.eks_readonly_cluster_role_binding,
    kubernetes_cluster_role_binding_v1.eksdeveloper_clusterrolebinding,
    kubernetes_role_binding_v1.eks_developer_role_binding
  ]
  data = {
    mapRoles = yamlencode(local.configmap_roles)
    mapUsers = yamlencode(local.configmap_users)
  }
}
