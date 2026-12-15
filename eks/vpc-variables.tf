variable "vpc_name" {
  description = "The name of the VPC."
  type        = string
}

variable "vpc_cidr_block" {
  description = "The IPv4 CIDR block for the VPC."
  type        = string
}

# variable "vpc_availability_zones" {
#   description = "The availability zones for the VPC subnets."
#   type        = list(string)
# }

variable "vpc_private_subnets" {
  description = "The IPv4 CIDR blocks for the private subnets."
  type        = list(string)
}

variable "vpc_public_subnets" {
  description = "The IPv4 CIDR blocks for the public subnets."
  type        = list(string)
}

# variable "vpc_database_subnets" {
#   description = "The IPv4 CIDR blocks for the database subnets."
#   type        = list(string)
# }

# variable "vpc_create_database_subnet_group" {
#   description = "Whether to create a database subnet group."
#   type        = bool
# }

# variable "vpc_create_database_subnet_route_table" {
#   description = "Whether to create a separate route table for database subnets."
#   type        = bool
# }

variable "vpc_enable_nat_gateway" {
  description = "Whether to create NAT gateways for private subnets."
  type        = bool
}

# variable "vpc_create_database_nat_gateway_route" {
#   description = "Whether to create a NAT gateway route for database subnets."
#   type        = bool
#   default     = false
# }

variable "vpc_create_database_internet_gateway_route" {
  description = "Whether to create an internet gateway route for database subnets."
  type        = bool
  default     = false
}

variable "vpc_single_nat_gateway" {
  description = "Whether to use a single shared NAT gateway across availability zones."
  type        = bool
}
