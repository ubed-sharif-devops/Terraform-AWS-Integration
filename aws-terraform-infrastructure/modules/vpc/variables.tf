variable "environment" {
  type        = string
  description = "Target deployment environment (e.g., dev, prod)"
}

variable "vpc_cidr" {
  type        = string
  description = "Base IPv4 CIDR block for the VPC"
}

variable "public_subnet_cidrs" {
  type        = list(string)
  description = "CIDR ranges for public subnets"
}

variable "private_subnet_cidrs" {
  type        = list(string)
  description = "CIDR ranges for private subnets"
}

variable "availability_zones" {
  type        = list(string)
  description = "Target AWS availability zones"
}

variable "single_nat_gateway" {
  type        = bool
  default     = false
  description = "Set to true for dev environments to reduce NAT Gateway costs"
}

variable "common_tags" {
  type        = map(string)
  default     = {}
  description = "Standard operational tags"
}
