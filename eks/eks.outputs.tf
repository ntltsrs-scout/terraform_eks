output "cluster_certificate_authority_data" {
  description = "The certificate authority data for the EKS cluster."
  value       = resource.aws_eks_cluster.eks_cluster.certificate_authority[0].data
}

output "cluster_name" {
  description = "The name of the EKS cluster."
  value       = resource.aws_eks_cluster.eks_cluster.name
}

output "cluster_endpoint" {
  description = "The endpoint for the EKS cluster."
  value       = resource.aws_eks_cluster.eks_cluster.endpoint
}

output "cluster_id" {
  description = "The ID of the EKS cluster."
  value       = resource.aws_eks_cluster.eks_cluster.id
}

output "open_id_connect_provider_arn" {
  description = "The ARN of the OIDC provider for the EKS cluster."
  value       = resource.aws_iam_openid_connect_provider.oidc_provider.arn
} 