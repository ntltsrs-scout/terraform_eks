variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "eu-west-1"
}

variable "aws_profile" {
  description = "AWS profile to use for authentication"
  type        = string
  default     = "default"
}

# variable "instance_type" {
#   description = "Type of EC2 instance to launch"
#   type        = string
#   default     = "t4g.micro"
# }

# variable "instance_type_list" {
#   description = "List of available EC2 instance types"
#   type        = list(string)
#   default     = ["t4g.micro", "t4g.small", "t4g.medium"]
# }

variable "instance_type_map" {
  description = "Map of instance types to their descriptions"
  type        = map(string)
  default     = {
    "dev"  = "t4g.micro",
    "test" = "t4g.micro",
    "prod" = "t4g.micro"
  }
}

# variable "instance_keypair" {
#   description = "Key pair name for SSH access to the EC2 instance"
#   type        = string
#   default     = "my-key-pair"
# }

variable "owner" {
  description = "Owner of the resources"
  type        = string
  default     = "ntserashchuk"
}