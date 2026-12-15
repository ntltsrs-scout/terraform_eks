output "vpc_id" {
  description = "The ID of the VPC."
  value       = module.vpc.vpc_id
}

output "vpc_public_subnets" {
  description = "The IDs of the public subnets."
  value       = module.vpc.public_subnets
}