variable "region" {
  type = string
}
variable "env" {
  type = string
}
variable "vpc_cidr" {
  type = string
}
variable "instance_type" {
  type = string
}
variable "asg_min" {
  type = number
}
variable "asg_max" {
  type = number
}
variable "my_ip_cidr" {
  type        = string
  description = "Your public IP as a /32, allowed to SSH to the bastion"

  validation {
    condition     = can(cidrhost(var.my_ip_cidr, 0)) && var.my_ip_cidr != "0.0.0.0/0"
    error_message = "my_ip_cidr must be a valid CIDR (e.g. 203.0.113.10/32) and must not be 0.0.0.0/0."
  }
}
variable "key_name" {
  type        = string
  default     = null
  description = "EC2 key pair for SSH"
}
