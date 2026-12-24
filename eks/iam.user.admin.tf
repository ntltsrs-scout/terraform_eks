resource "aws_iam_user" "admin_user" {
  name = "${local.owner}-admin-user"
  path = "/"

  tags = local.common_tags
}

resource "aws_iam_user_policy_attachment" "admin_user" {
  user = aws_iam_user.admin_user.name       
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}

resource "aws_iam_user" "basic_user" {
  name = "${local.owner}-basic-user"
  path = "/"

  tags = local.common_tags
}

resource "aws_iam_user_policy" "basic_user" {
  user = aws_iam_user.basic_user.name
  name = "${local.owner}-eks-full-access-policy"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
           "iam:ListRoles",
            "eks:*",
            "ssm:GetParameter"
        ]
        Resource = [ "*"
        ]
      }
    ]
  })
}