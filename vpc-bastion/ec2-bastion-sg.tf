module "ec2-bastion-security-group" {
  source  = "terraform-aws-modules/security-group/aws"
  version = "6.0.0"

  name        = "${local.owner}-bastion-sg"
  description = "Security group for the bastion host"
  vpc_id      = module.vpc.vpc_id

  ingress_rules = {
    ssh = {
      from_port   = 22
      to_port     = 22
      ip_protocol = "tcp"
      cidr_ipv4   = "185.53.133.74/32"
      description = "SSH from administrator public IP"
    }
  }

  egress_rules = {
    all = {
      ip_protocol = "-1"
      cidr_ipv4   = "0.0.0.0/0"
    }
  }


  tags = {
    Name  = "${local.owner}-bastion-sg"
    owner = local.owner
  }
}
