module "vpc" {
  source = "../../modules/vpc"

  env             = "dev"
  vpc_cidr        = "10.0.0.0/16"
  public_subnet   = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet  = ["10.0.101.0/24", "10.0.102.0/24"]
  azs             = ["ap-south-1a", "ap-south-1b"]
}
module "security" {
  source = "../../modules/security"

  vpc_id = module.vpc.vpc_id
  env = "dev"
}

module "iam" {
  source = "../../modules/iam"
  env    = "dev"
}

module "ec2" {
  source                  = "../../modules/ec2"
  env                     = "dev"
  subnets                 = module.vpc.private_subnets
  security_group_id       = module.security.ec2_sg_id
  instance_type           = "t3.micro"
  ami_id                  = "ami-0f58b397bc5c1f2e8"
  instance_profile_name   = module.iam.instance_profile_name
}




module "alb" {
  source            = "../../modules/alb"
  env       = "dev"
  subnets           = module.vpc.public_subnets
  vpc_id            = module.vpc.vpc_id
  security_group_id = module.security.alb_sg_id
  asg_name          = module.ec2.asg_name
}