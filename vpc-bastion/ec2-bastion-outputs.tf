output "ec2_bastion_public_ip" {
  description = "The public IP address of the EC2 bastion instance."
  value       = module.ec2_public.public_ip
}

output "ec2_bastion_eip" {
  description = "The Elastic IP address associated with the EC2 bastion instance."
  value       = aws_eip.bastion_eip.public_ip
}