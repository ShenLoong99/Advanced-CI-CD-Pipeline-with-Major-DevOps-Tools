module "vpc" {
  source = "./modules/vpc"
}

module "sg" {
  source = "./modules/sg"
  vpc_id = module.vpc.vpc_id
}

module "devops" {
  source           = "./modules/ec2"
  public_subnet_id = module.vpc.public_subnet_id
  sg_id            = module.sg.sg_id
  instance_names   = ["Ansible-Controller", "Jenkins-Master", "Jenkins-Agent"]
}
