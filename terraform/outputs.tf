output "alb_dns_name" {
  value = module.alb.dns_name
}
output "bastion_public_ip" {
  value = module.compute.bastion_public_ip
}
output "vpc_id" {
  value = module.vpc.vpc_id
}