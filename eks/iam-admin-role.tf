resource "aws_iam_role" "eks_admin_role" {
  name = "${local.owner}-eks-admin-role"
  assume_role_policy = data.aws_iam_policy_document.assume_role_policy.json
  tags = local.common_tags
}


data "aws_iam_policy_document" "assume_role_policy" {
  statement {
    effect = "Allow"

    principals {
      type        = "AWS"
      identifiers = [
        "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
      ]
    }

    actions = ["sts:AssumeRole"]
  }
}


resource "aws_iam_role_policy_attachment" "aws_iam_role_policy_attachment" {
  role       = aws_iam_role.eks_admin_role.name
  policy_arn = aws_iam_policy.aws_iam_role_policy.arn
}

resource "aws_iam_policy" "aws_iam_role_policy" {
  name        = "${local.owner}-eks-full-access-policy"
  policy      = data.aws_iam_policy_document.eks_full_access_policy.json
}

data "aws_iam_policy_document" "eks_full_access_policy" {
  statement {
    effect    = "Allow"
    actions   = [
          "eks:*",
            "iam:ListRoles",
            "ssm:GetParameter"
        ]
    resources = ["*"]
  }
}
