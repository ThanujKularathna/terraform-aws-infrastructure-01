module "myvpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
}

module "sub1" {
  source                   = "./modules/subnet"
  vpc_id                   = module.myvpc.vpc_id
  subnet_cidr              = var.subnet1_cidr
  subnet_availability_zone = var.subnet1_az
  map_public_ip_on_launch  = true
  subnet_name              = "subnet-1"
}

module "sub2" {
  source                   = "./modules/subnet"
  vpc_id                   = module.myvpc.vpc_id
  subnet_cidr              = var.subnet2_cidr
  subnet_availability_zone = var.subnet2_az
  map_public_ip_on_launch  = true
  subnet_name              = "subnet-2"
}

module "route_table" {
  source     = "./modules/route-table"
  vpc_id     = module.myvpc.vpc_id
  igw_id     = module.myvpc.igw_id
  subnet1_id = module.sub1.subnet_id
  subnet2_id = module.sub2.subnet_id
  rt_name    = "main-rt"
}

module "security_group" {
  source  = "./modules/security-group"
  sg_name = var.sg_name
  vpc_id  = module.myvpc.vpc_id
}

module "s3" {
  source      = "./modules/s3"
  bucket_name = var.bucket_name
}

module "webserver1" {
  source        = "./modules/ec2"
  ami           = var.ami
  instance_type = var.instance_type
  sg_id         = module.security_group.sg_id
  subnet_id     = module.sub1.subnet_id
  user_data     = file("user/userdata1.sh")
  instance_name = "webserver-1"
}

module "webserver2" {
  source        = "./modules/ec2"
  ami           = var.ami
  instance_type = var.instance_type
  sg_id         = module.security_group.sg_id
  subnet_id     = module.sub2.subnet_id
  user_data     = file("user/userdata2.sh")
  instance_name = "webserver-2"
}

module "alb" {
  source       = "./modules/alb"
  alb_name     = var.alb_name
  tg_name      = var.tg_name
  vpc_id       = module.myvpc.vpc_id
  sg_id        = module.security_group.sg_id
  subnet_ids   = [module.sub1.subnet_id, module.sub2.subnet_id]
  instance1_id = module.webserver1.instance_id
  instance2_id = module.webserver2.instance_id
}

output "loadbalancerdns" {
  value = module.alb.alb_dns_name
}
