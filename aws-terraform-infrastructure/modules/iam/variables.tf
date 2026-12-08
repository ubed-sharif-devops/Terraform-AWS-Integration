variable "environment" {
  type        = string
  description = "Target deployment environment"
}

variable "common_tags" {
  type        = map(string)
  default     = {}
  description = "Standard operational tags"
}
