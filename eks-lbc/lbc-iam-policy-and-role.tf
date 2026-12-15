resource "aws_iam_policy" "lbc_iam_policy" {
  name        = "${local.owner}-AWSLoadBalancerControllerIAMPolicy"
  path        = "/"
  description = "IAM policy for AWS Load Balancer Controller"

  policy      = data.http.lbc_iam_policy.response_body
}

output "lbc_iam_policy_arn" {
  description = "The ARN of the IAM policy for the AWS Load Balancer Controller."
  value       = aws_iam_policy.lbc_iam_policy.arn
}

resource "aws_iam_role" "lbc_iam_role" {
  name = "${local.owner}-AWSLoadBalancerControllerIAMRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Federated = data.aws_iam_openid_connect_provider.oidc_provider.arn
        }
        Condition = {
          StringEquals = {
            "${replace(data.aws_iam_openid_connect_provider.oidc_provider.url, "https://", "")}:sub" = "system:serviceaccount:kube-system:aws-load-balancer-controller"
            "${replace(data.aws_iam_openid_connect_provider.oidc_provider.url, "https://", "")}:aud" = "sts.amazonaws.com"
          }
        }
        Action = "sts:AssumeRoleWithWebIdentity"
      }
    ]
  })

  tags = merge(
    {
      Name = "${local.owner}-AWSLoadBalancerControllerIAMRole"
    },
    local.common_tags
  )
}

resource "aws_iam_role_policy_attachment" "lbc_iam_role_policy_attachment" {
  role       = aws_iam_role.lbc_iam_role.name
  policy_arn = aws_iam_policy.lbc_iam_policy.arn
}

output "lbc_iam_role_arn" {
  description = "The ARN of the IAM role for the AWS Load Balancer Controller."
  value       = aws_iam_role.lbc_iam_role.arn
}