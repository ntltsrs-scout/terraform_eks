resource "aws_iam_role" "eks_developer_role" {
  name = "${local.owner}-eks-developer-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
  tags = local.common_tags
}

resource "aws_iam_role_policy_attachment" "eks_developer_role_policy_attachment" {
  role       = aws_iam_role.eks_developer_role.name
  policy_arn = aws_iam_policy.eks_developer_policy.arn
}

resource "aws_iam_policy" "eks_developer_policy" {
  name        = "${local.owner}-eks-developer-policy"
  policy      = data.aws_iam_policy_document.eks_developer_policy.json
}

data "aws_iam_policy_document" "eks_developer_policy" {
  statement {
    effect    = "Allow"
    actions   = [
            "iam:ListRoles",
            "ssm:GetParameter",
            "eks:Describe*",
            "eks:List*",
            "eks:AccessKubernetesApi"
        ]
    resources = ["*"]
  }
}