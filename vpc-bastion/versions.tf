terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.70"
    }
  }

  required_version = "~> 1.5.7"
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile
}