output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnets" {
  value = module.vpc.public_subnets
}

output "private_subnets" {
  value = module.vpc.private_subnets
}

output "alb_sg" {
  value = module.security.alb_sg_id
}

output "ec2_sg" {
  value = module.security.ec2_sg_id
}

output "rds_sg" {
  value = module.security.rds_sg_id
}

output "alb_dns" {
  value = module.alb.alb_dns
}

output "db_endpoint" {
  value = module.rds.db_endpoint
}