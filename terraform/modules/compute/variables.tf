variable "env" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnets" {
  type        = list(string)
  description = "Subnets for the app ASG"
}

variable "public_subnets" {
  type        = list(string)
  description = "Public subnets; bastion uses the first"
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

variable "alb_sg_id" {
  type        = string
  description = "ALB security group, allowed to reach the app port"
}

variable "target_group_arn" {
  type = string
}

variable "my_ip_cidr" {
  type        = string
  description = "CIDR allowed to SSH to the bastion"
}

variable "key_name" {
  type        = string
  default     = null
  description = "EC2 key pair for SSH"
}

variable "app_port" {
  type    = number
  default = 80
}

variable "ami_ssm_parameter" {
  type        = string
  default     = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  description = "SSM parameter for the AMI (Amazon Linux 2023)"
}
