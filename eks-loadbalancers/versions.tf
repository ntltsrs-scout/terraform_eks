terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.70"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 3.5"
    }
  }

  required_version = ">= 1.11, < 2.0"

  backend "s3" {
    bucket         = "ntserashchuk-terraform-state"
    key            = "eks-loadbalancers/terraform.tfstate"
    region         = "eu-west-1"
    use_lockfile   = true
    profile        = "default"
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}

provider "kubernetes" {
  host                   = data.terraform_remote_state.eks.outputs.cluster_endpoint
  cluster_ca_certificate = base64decode(data.terraform_remote_state.eks.outputs.cluster_certificate_authority_data)

  exec {
    api_version = "client.authentication.k8s.io/v1beta1"
    command     = "aws"
    args = [
      "eks", "get-token",
      "--cluster-name", data.terraform_remote_state.eks.outputs.cluster_name,
      "--region", var.aws_region,
      "--profile", var.aws_profile,
    ]
  }
}


data "aws_eks_cluster" "eks_cluster" {
  name = data.terraform_remote_state.eks.outputs.cluster_name
}

data "aws_eks_cluster_auth" "eks_cluster" {
  name = data.terraform_remote_state.eks.outputs.cluster_id
}

