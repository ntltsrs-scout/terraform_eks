resource "aws_iam_group" "eks_readonly_group" {
  name = "${local.owner}-eks-readonly-group"
  path = "/"
}

resource "aws_iam_group_policy" "eks_readonly_group_assumerole_policy" {
  name  = "${local.owner}-eks-readonly-group-policy"
  group = aws_iam_group.eks_readonly_group.name

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "sts:AssumeRole",
        ]
        Effect   = "Allow"
        Sid      = "AllowAssumeOrganisationAccountRole"
        Resource = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${aws_iam_role.eks_readonly_role.name}"
      },
    ]
  })
}

resource "aws_iam_user" "eks_readonly_user" {
  name = "${local.owner}-eks-readonly-user"
  path = "/"
  force_destroy = true

  tags = local.common_tags
}

resource "aws_iam_group_membership" "eks_readonly" {
  name = "${local.owner}-eks-readonly-group-membership"
  users = [
    aws_iam_user.eks_readonly_user.name,
  ]
  group = aws_iam_group.eks_readonly_group.name
}