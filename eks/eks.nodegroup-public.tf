# resource "aws_eks_node_group" "eks_node_group_public" {
#   cluster_name    = aws_eks_cluster.eks_cluster.name
#   node_group_name = "${local.owner}-${var.cluster_name}-public-node-group"
#   node_role_arn   = aws_iam_role.eks_nodegroup_role.arn
#   subnet_ids      = module.vpc.public_subnets
#   version         = var.cluster_version
#   ami_type        = "AL2023_x86_64_STANDARD"
#   capacity_type   = "ON_DEMAND"
#   disk_size       = 20
#   instance_types  = ["t3.medium"]

#   # remote_access {
#   #   ec2_ssh_key = var.instance_keypair
#   # }

#   scaling_config {
#     desired_size = 3
#     max_size     = 3
#     min_size     = 1
#   }

#   update_config {
#     max_unavailable = 1
#     # max_unavailable_percentage = 50
#   }

#   # Ensure that IAM Role permissions are created before and deleted after EKS Node Group handling.
#   # Otherwise, EKS will not be able to properly delete EC2 Instances and Elastic Network Interfaces.
#   depends_on = [
#     module.vpc,
#     aws_iam_role_policy_attachment.eks_worker_node_policy,
#     aws_iam_role_policy_attachment.eks_cni_policy,
#     aws_iam_role_policy_attachment.eks_registry_policy,
#     kubernetes_config_map_v1.aws_auth
#   ]
# }
