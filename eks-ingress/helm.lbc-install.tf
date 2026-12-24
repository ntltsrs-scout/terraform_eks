resource "helm_release" "loadbalancer_controller" {
  depends_on = [aws_iam_role.lbc_iam_role, aws_iam_role_policy_attachment.lbc_iam_role_policy_attachment]
  name       = "${data.aws_eks_cluster.eks_cluster.name}-aws-load-balancer-controller"
  repository = "https://aws.github.io/eks-charts"
  chart      = "aws-load-balancer-controller"
  namespace  = "kube-system"

  set {
    name  = "clusterName"
    value = data.aws_eks_cluster.eks_cluster.name
  }

  set {
    name  = "serviceAccount.create"
    value = "true"
  }

  set {
    name  = "serviceAccount.name"
    value = "aws-load-balancer-controller"
  }

  set {
    name  = "serviceAccount.annotations.eks\\.amazonaws\\.com/role-arn"
    value = aws_iam_role.lbc_iam_role.arn
  }

  set {
    name  = "region"
    value = var.aws_region
  }

  set {
    name  = "vpcId"
    value = data.aws_vpc.eks_vpc.id
  }

  set {
    name  = "image.repository"
    value = "602401143452.dkr.ecr.eu-west-1.amazonaws.com/amazon/aws-load-balancer-controller"
  }
}

output "lbc_helm_metadata" {
  description = "The Helm metadata for the AWS Load Balancer Controller."
  value       = helm_release.loadbalancer_controller.metadata
}