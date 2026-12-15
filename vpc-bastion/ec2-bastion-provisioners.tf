resource "null_resource" "copy_ssh_key" {
  depends_on = [
    aws_eip_association.eip_assoc,
    module.ec2-bastion-security-group,
    module.vpc,
  ]

  connection {
    type        = "ssh"
    user        = "ec2-user"
    host        = aws_eip.bastion_eip.public_ip
    private_key = file("${path.module}/private-key/${var.instance_keypair}.pem")
  }

  provisioner "file" {
    source      = "${path.module}/private-key/${var.instance_keypair}.pem"
    destination = "/home/ec2-user/.ssh/${var.instance_keypair}.pem"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod 400 /home/ec2-user/.ssh/${var.instance_keypair}.pem"
    ]
  }

  provisioner "local-exec" {
    command = "echo VPC created on ${module.vpc.vpc_id} >> vpc_creation.log"
  }
}
