
#bastion instance type
variable "instance_type" {
  description = "The instance type for EC2 instances."
  type        = string
  default     = "t4g.micro"
}

variable "instance_keypair" {
  description = "The key pair name for SSH access to the EC2 instances."
  type        = string
  default     = "ntserashchuk-key"
}