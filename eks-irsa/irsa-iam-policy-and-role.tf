resource "aws_iam_role" "irsa_iam_role" {
  name = "${data.aws_eks_cluster.eks_cluster.name}-irsa-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = data.aws_iam_openid_connect_provider.oidc_provider.arn
        }
        Action = "sts:AssumeRoleWithWebIdentity"
        Condition = {
          StringEquals = {
            "${replace(data.aws_iam_openid_connect_provider.oidc_provider.url, "https://", "")}:sub" = "system:serviceaccount:default:irsa-demo-sa"
          }
        }
      }
    ]
  })

  tags = merge(
    {
      Name = "${data.aws_eks_cluster.eks_cluster.name}-irsa-role"
    },
    local.common_tags
  )
}

resource "aws_iam_role_policy_attachment" "irsa_iam_role_policy_attachment" {
  role       = aws_iam_role.irsa_iam_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

output "irsa_iam_role_arn" {
  description = "The ARN of the IAM role for IRSA."
  value       = aws_iam_role.irsa_iam_role.arn
}