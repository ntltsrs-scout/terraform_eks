resource "aws_iam_group" "eks_developer_group" {
  name = "${local.owner}-eks-developer-group"
  path = "/"
}

resource "aws_iam_group_policy_attachment" "eks_developer_group_policy_attachment" {
  group      = aws_iam_group.eks_developer_group.name
  policy_arn = aws_iam_policy.eks_developer_iam_group_assumerole_policy.arn
}

resource "aws_iam_policy" "eks_developer_iam_group_assumerole_policy" {
    name = "${local.owner}-eks-developer-iam-group-assumerole-policy"
    policy = data.aws_iam_policy_document.eks_developer_iam_group_assumerole_policy.json
}

data "aws_iam_policy_document" "eks_developer_iam_group_assumerole_policy" {
    statement {
        sid = "AllowAssumeOrganizationAccountRole"
        effect = "Allow"
    
        actions = [
        "sts:AssumeRole"
        ]
    
        resources = [
        aws_iam_role.eks_developer_role.arn
        ]
    }
}

resource "aws_iam_user" "eks_developer_user" {
  name = "${local.owner}-eks-developer-user"
  path = "/"

  tags = local.common_tags
}

resource "aws_iam_group_membership" "eks_developer_group_membership" {
  name = "${local.owner}-eks-developer-group-membership"
  users = [
    aws_iam_user.eks_developer_user.name
  ]
  group = aws_iam_group.eks_developer_group.name
}