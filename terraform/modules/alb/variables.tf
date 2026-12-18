variable "env" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "public_subnets" {
  type        = list(string)
  description = "Public subnets for the ALB (2+ AZs)"
}

variable "app_port" {
  type        = number
  default     = 80
  description = "Port the app listens on"
}

variable "health_check_path" {
  type    = string
  default = "/"
}
