terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.70"
    }
  }
  #required_version = "~> 1.5.7"
}

provider "aws" {
  region = var.aws_region
  profile = "default"
}

resource "aws_default_vpc" "mainvpc" {

  tags = {
    Name = var.owner
    owner = var.owner
  }
}

# resource "aws_subnet" "main_subnet" {
#   vpc_id            = aws_vpc.mainvpc.id
#   cidr_block        = "10.0.1.0/24"
#   availability_zone = "eu-west-1a"

#   tags = {
#     Name = "ntserashchuk"
#   }
# }