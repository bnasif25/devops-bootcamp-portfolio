provider "aws" {
  region = "eu-central-1"
}

module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = "10.0.0.0/16"
  env      = "dev"
}

module "sg" {
  source  = "./modules/sg"
  vpc_id  = module.vpc.vpc_id
  env     = "dev"
}

module "ec2" {
  source       = "./modules/ec2"
  ami_id       = "ami-0a1ee2fb28fe05df3"
  subnet_id    = module.vpc.subnet_id
  sg_id        = module.sg.sg_id
  env          = "dev"
}
