variable "aws_region" {
  description = "The AWS region to deploy resources in."
  type        = string
  default     = "eu-west-1"
}

variable "aws_profile" {
  description = "The AWS profile to use for authentication."
  type        = string
  default     = "default"
}

variable "owner" {
  description = "The owner of the resources."
  type        = string
  default     = "ntserashchuk"
}


variable "instance_keypair" {
  description = "The key pair name for SSH access to the EC2 instances."
  type        = string
  default     = "ntserashchuk-key"
}

