resource "aws_instance" "ec2demo" {
  ami           = data.aws_ami.amzlinux2.id
#  subnet_id     = aws_subnet.main_subnet.id
  instance_type = var.instance_type_map["dev"]
 # key_name      = var.instance_keypair
  vpc_security_group_ids = [
    aws_security_group.vpc-ssh.id,
    aws_security_group.vpc-web.id
  ]
  for_each = toset(keys({for az, instance_type in data.aws_ec2_instance_type_offerings.ec2_available_types : 
    az => instance_type.instance_types if length(instance_type.instance_types) > 0 }))
  availability_zone = each.value
  user_data = <<-EOF
              #!/bin/bash
              echo "Hello, World!" > index.html
              nohup python -m SimpleHTTPServer 80 &
              EOF

  tags = {
    owner = var.owner
  }
}

