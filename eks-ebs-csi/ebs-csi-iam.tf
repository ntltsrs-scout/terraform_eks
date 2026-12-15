data "http" "ebs_csi_iam_policy" {
  url = "https://raw.githubusercontent.com/kubernetes-sigs/aws-ebs-csi-driver/master/docs/example-iam-policy.json"

  request_headers = {
    Accept = "application/json"
  }
}

resource "aws_iam_policy" "ebs_csi_iam_policy" {
  name        = "${data.aws_eks_cluster.eks_cluster.name}-ebs-csi-policy"
  description = "Permissions for the EBS CSI driver."
  policy      = data.http.ebs_csi_iam_policy.response_body

  tags = local.common_tags
}

output "ebs_csi_iam_policy" {
  description = "The IAM policy for the EBS CSI driver."
  value       = data.http.ebs_csi_iam_policy.response_body
}

output "ebs_csi_iam_policy_arn" {
  value = aws_iam_policy.ebs_csi_iam_policy.arn
}


resource "aws_iam_role" "ebs_csi_iam_role" {
  name = "${data.aws_eks_cluster.eks_cluster.name}-ebs-csi-role"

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
            "${replace(data.aws_iam_openid_connect_provider.oidc_provider.url, "https://", "")}:sub" = "system:serviceaccount:kube-system:ebs-csi-controller-sa"
            "${replace(data.aws_iam_openid_connect_provider.oidc_provider.url, "https://", "")}:aud" = "sts.amazonaws.com"
          }
        }
        Action = "sts:AssumeRoleWithWebIdentity"
      }
    ]
  })

  tags = merge(
    {
      Name = "${data.aws_eks_cluster.eks_cluster.name}-ebs-csi-role"
    },
    local.common_tags
  )
}

output "ebs_csi_iam_role_arn" {
  description = "The ARN of the IAM role for the EBS CSI driver."
  value       = aws_iam_role.ebs_csi_iam_role.arn
}

resource "aws_iam_role_policy_attachment" "ebs_csi_iam_role_policy_attachment" {
  role       = resource.aws_iam_role.ebs_csi_iam_role.name
  policy_arn = aws_iam_policy.ebs_csi_iam_policy.arn
}
