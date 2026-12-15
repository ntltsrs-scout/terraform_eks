resource "aws_iam_group" "eksadmins_iam_group" {
  name = "${local.owner}-eksadmins"
  path = "/"
}

resource "aws_iam_group_policy" "eksadmins_iam_group_assumerole_policy" {
  name  = "${local.owner}-eksadmins-group-policy"
  group = aws_iam_group.eksadmins_iam_group.name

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
        Resource = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/${aws_iam_role.eks_admin_role.name}"
      },
    ]
  })
}

resource "aws_iam_user" "eksadmins_admin_user" {
  name = "${local.owner}-eksadmins-admin-user"
  path = "/"
  force_destroy = true

  tags = local.common_tags
}

resource "aws_iam_group_membership" "eksadmins" {
  name = "${local.owner}-eksadmins-group-membership"
  users = [
    aws_iam_user.eksadmins_admin_user.name,
  ]
      group = aws_iam_group.eksadmins_iam_group.name
}

