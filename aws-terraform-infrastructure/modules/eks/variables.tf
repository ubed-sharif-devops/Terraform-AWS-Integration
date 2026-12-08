variable "environment" {
  type        = string
  description = "Target deployment environment"
}

variable "vpc_id" {
  type        = string
  description = "Target VPC ID"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Public subnet IDs"
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs"
}

variable "cluster_role_arn" {
  type        = string
  description = "ARN of the EKS cluster IAM role"
}

variable "node_role_arn" {
  type        = string
  description = "ARN of the EKS node group worker IAM role"
}

variable "kubernetes_version" {
  type        = string
  default     = "1.30"
  description = "Kubernetes control plane version"
}

variable "enable_public_endpoint" {
  type        = bool
  default     = false
  description = "Toggle public API server endpoint"
}

variable "node_capacity_type" {
  type        = string
  default     = "ON_DEMAND"
  description = "Capacity type for worker nodes (ON_DEMAND or SPOT)"
}

variable "node_instance_types" {
  type        = list(string)
  default     = ["t3.medium"]
  description = "EC2 instance types for EKS worker nodes"
}

variable "scaling_config" {
  type = object({
    desired_size = number
    min_size     = number
    max_size     = number
  })
  default = {
    desired_size = 2
    min_size     = 1
    max_size     = 4
  }
  description = "Autoscaling configuration parameters for node group"
}

variable "common_tags" {
  type        = map(string)
  default     = {}
  description = "Standard operational tags"
}
