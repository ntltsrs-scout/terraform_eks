module "ec2_public" {
  source = "terraform-aws-modules/ec2-instance/aws"

  name = "${local.owner}-bastion"

  instance_type          = var.instance_type
  key_name               = var.instance_keypair
  ami                    = data.aws_ami.amzlinux2.id
  vpc_security_group_ids = [module.ec2-bastion-security-group.id]
  # monitoring    = true
  subnet_id = module.vpc.public_subnets[0]

  tags = local.common_tags
}


resource "aws_eip_association" "eip_assoc" {
  instance_id   = module.ec2_public.id
  allocation_id = aws_eip.bastion_eip.id
}


resource "aws_eip" "bastion_eip" {
  depends_on = [
    module.ec2_public,
    module.vpc
  ]
  domain = "vpc"
  tags   = local.common_tags
}
