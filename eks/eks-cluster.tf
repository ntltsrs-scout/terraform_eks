resource "aws_eks_cluster" "eks_cluster" {
  name     = var.cluster_name
  role_arn = aws_iam_role.eks_cluster_role.arn
  version  = var.cluster_version

  vpc_config {
    subnet_ids              = module.vpc.public_subnets
    endpoint_private_access = var.cluster_endpoint_private_access
    endpoint_public_access  = var.cluster_endpoint_public_access
  }

  #    access_config {
  #     authentication_mode = "API"
  #   }

  kubernetes_network_config {
    service_ipv4_cidr = var.cluster_service_ipv4_cidr
  }

  # Enable cluster logging for all available log types
  enabled_cluster_log_types = ["api", "audit", "authenticator", "controllerManager", "scheduler"]


  # Ensure that IAM Role permissions are created before and deleted
  # after EKS Cluster handling. Otherwise, EKS will not be able to
  # properly delete EKS managed EC2 infrastructure such as Security Groups.
  depends_on = [
    aws_iam_role_policy_attachment.eks_cluster_policy,
    aws_iam_role_policy_attachment.eks_vpc_resource_controller_policy,
    aws_iam_role.eks_cluster_role,
  ]
  
}

resource "aws_vpc_security_group_ingress_rule" "public_nodeport" {
  security_group_id = aws_eks_cluster.eks_cluster.vpc_config[0].cluster_security_group_id

  cidr_ipv4   = "185.53.133.74/32"
  ip_protocol = "tcp"
  from_port   = 30000
  to_port     = 30000
  description = "HTTP NodePort access from my IP"
}

