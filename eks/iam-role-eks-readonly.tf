resource "aws_iam_role" "eks_readonly_role" {
  name = "${local.owner}-eks-readonly-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
  tags = local.common_tags
}



resource "aws_iam_role_policy_attachment" "aws_eks_readonly_role_policy_attachment" {
  role       = aws_iam_role.eks_readonly_role.name
  policy_arn = aws_iam_policy.aws_eks_readonly_policy.arn
}

resource "aws_iam_policy" "aws_eks_readonly_policy" {
  name        = "${local.owner}-eks-readonly-policy"
  policy      = data.aws_iam_policy_document.eks_readonly_policy.json
}

data "aws_iam_policy_document" "eks_readonly_policy" {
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
