
data "aws_availability_zones" "available" {
  state = "available"
}


module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.7.3"

  name            = var.owner
  cidr            = var.vpc_cidr_block
  azs             = data.aws_availability_zones.available.names
  private_subnets = var.vpc_private_subnets
  public_subnets  = var.vpc_public_subnets

  # EKS nodes in public subnets need public IPs to reach the public cluster endpoint.
  map_public_ip_on_launch = true

  # create_database_subnet_group       = var.vpc_create_database_subnet_group
  # create_database_subnet_route_table = var.vpc_create_database_subnet_route_table
  # database_subnets                   = var.vpc_database_subnets

  # create_database_nat_gateway_route      = var.vpc_create_database_nat_gateway_route
  # create_database_internet_gateway_route = var.vpc_create_database_internet_gateway_route

  enable_nat_gateway = var.vpc_enable_nat_gateway
  single_nat_gateway = var.vpc_single_nat_gateway

  enable_dns_hostnames = true
  enable_dns_support   = true

  public_subnet_tags = {
    Name  = "${var.owner}-public"
    owner = var.owner
  }

  private_subnet_tags = {
    Name  = "${var.owner}-private"
    owner = var.owner
  }

  # database_subnet_tags = {
  #   Name  = "${var.owner}-database"
  #   owner = var.owner
  # }

  tags = {
    owner = var.owner
  }

  vpc_tags = {
    Name  = "${var.owner}-vpc"
    owner = var.owner
  }
}
