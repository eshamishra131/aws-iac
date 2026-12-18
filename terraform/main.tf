module "vpc" {
  source   = "./modules/vpc"
  env      = var.env
  vpc_cidr = var.vpc_cidr
}

module "alb" {
  source         = "./modules/alb"
  env            = var.env
  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets_ids
}

module "compute" {
  source           = "./modules/compute"
  env              = var.env
  vpc_id           = module.vpc.vpc_id
  private_subnets  = module.vpc.private_subnets_ids
  public_subnets   = module.vpc.public_subnets_ids
  instance_type    = var.instance_type
  asg_min          = var.asg_min
  asg_max          = var.asg_max
  alb_sg_id        = module.alb.security_group_id
  target_group_arn = module.alb.target_group_arn
  my_ip_cidr       = var.my_ip_cidr
  key_name         = var.key_name
}