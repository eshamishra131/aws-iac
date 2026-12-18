variable "env" {
  type        = string
  description = "Environment name, used as a name prefix"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR block"
}

variable "az_count" {
  type        = number
  default     = 2
  description = "Number of AZs"
}

variable "enable_nat_gateway" {
  type        = bool
  default     = true
  description = "Single NAT gateway for private subnet egress (not free tier)"
}
