module "vpc" {
  source = "./modules/vpc"

  vpc_cidr         = var.vpc_cidr
  public_subnets   = var.public_subnets
  private_subnets  = var.private_subnets
  database_subnets = var.database_subnets
  azs              = var.azs
}

module "security" {
  source = "./modules/security"

  vpc_id = module.vpc.vpc_id
}

module "alb" {
  source = "./modules/alb"

  vpc_id         = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  alb_sg         = module.security.alb_sg_id
}

module "ec2" {
  source = "./modules/ec2"

  private_subnets  = module.vpc.private_subnets
  ec2_sg           = module.security.ec2_sg_id
  target_group_arn = module.alb.target_group_arn

  db_endpoint = module.rds.db_endpoint
  db_user     = "admin"
  db_password = "Password1234!"
}

module "rds" {
  source = "./modules/rds"

  db_subnets = module.vpc.database_subnets
  rds_sg     = module.security.rds_sg_id
}
