# output "instance_publicip" {
#     description = "Public IP address of the EC2 instance"
#     value       = aws_instance.ec2demo.public_ip
# }

# output "instance_publicdns" {
#     description = "Public DNS name of the EC2 instance"
#     value       = aws_instance.ec2demo.public_dns    
# }

output "instance_dns_list" {
    description = "List of public DNS names of the EC2 instances"
    value = toset([ for instance in aws_instance.ec2demo : instance.public_dns ])
}

output "instance_ip_map" {
    description = "Map of instance IDs to their public IP addresses"
    value = { for instance in aws_instance.ec2demo : instance.id => instance.public_ip }
}

output "instance_ip_map_indexed" {
    description = "Map of instances index to their public IP addresses"
    value = { for i, instance in aws_instance.ec2demo : i => instance.public_ip }
}

output "available_azs_instance_types" {
  description = "List of available availability zones by instance types in the specified region"
  value       = keys({for az, instance_type in data.aws_ec2_instance_type_offerings.ec2_available_types : 
  az => instance_type.instance_types if length(instance_type.instance_types) > 0 })
}

# output "instance_public_dns" {
#     description = "Legacy splat expression for public DNS names of the EC2 instances"
#     value       = aws_instance.ec2demo[*].public_dns
# }