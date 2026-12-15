variable "cluster_name" {
  description = "The name of the EKS cluster."
  type        = string
  default     = "eks-cluster"
}

variable "cluster_service_ipv4_cidr" {
  description = "The IPv4 CIDR block for the EKS cluster service."
  type        = string
  default     = null
}

variable "cluster_version" {
  description = "The Kubernetes version for the EKS cluster."
  type        = string
  default     = "1.37"
}

variable "cluster_endpoint_private_access" {
  description = "Whether the EKS cluster endpoint is accessible privately."
  type        = bool
  default     = false
}

variable "cluster_endpoint_public_access" {
  description = "Whether the EKS cluster endpoint is accessible publicly."
  type        = bool
  default     = true
}

variable "cluster_endpoint_public_access_cidrs" {
  description = "The CIDR blocks allowed to access the EKS cluster endpoint publicly."
  type        = list(string)
  default     = ["0.0.0.0/0"]
}


