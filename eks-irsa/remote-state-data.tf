data "terraform_remote_state" "eks" {
  backend = "s3"
  config = {
    bucket = "ntserashchuk-terraform-state"
    key    = "eks/terraform.tfstate"
    region = "eu-west-1"
  }
}

data "aws_eks_cluster" "eks_cluster" {
  name = data.terraform_remote_state.eks.outputs.cluster_name
}

data "aws_eks_cluster_auth" "eks_cluster" {
  name = data.terraform_remote_state.eks.outputs.cluster_id
}

data "aws_iam_openid_connect_provider" "oidc_provider" {
  url = data.aws_eks_cluster.eks_cluster.identity[0].oidc[0].issuer
}