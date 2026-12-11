
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.subnet_cidr
  vpc_name          = var.vpc_name
  availability_zone = var.availability_zone
}

module "security_group" {
  source = "./modules/security-group"

  sg_name = var.sg_name
  vpc_id  = module.vpc.vpc_id

  ingress_rules = var.ingress_rules
}

module "ec2" {
  source = "./modules/ec2"

  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = module.vpc.subnet_id
  security_group_ids = [
    module.security_group.security_group_id
  ]

  key_name      = var.key_name
  instance_name = var.instance_name
  volume_size   = var.volume_size
}
