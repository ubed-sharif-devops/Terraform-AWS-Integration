variable "environment" {
  type        = string
  description = "Target deployment environment"
}

variable "vpc_id" {
  type        = string
  description = "Target VPC ID"
}

variable "public_subnet_id" {
  type        = string
  description = "Public subnet ID where the Bastion host will be launched"
}

variable "iam_instance_profile_name" {
  type        = string
  description = "IAM instance profile name attached to the EC2 host"
}

variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "Instance type for the Bastion node"
}

variable "admin_ssh_cidr_blocks" {
  type        = list(string)
  default     = ["0.0.0.0/0"]
  description = "Allowed CIDR ranges for SSH access"
}

variable "key_name" {
  type        = string
  default     = ""
  description = "Optional EC2 SSH key pair name"
}

variable "common_tags" {
  type        = map(string)
  default     = {}
  description = "Standard operational tags"
}
