provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source                = "../modules/VPC"
  cidr_block            = "10.0.0.0/16"
  vpc_name              = "demo-vpc"
  public_subnet_cidrs   = ["10.0.1.0/24", "10.0.2.0/24"]
  availability_zones    = ["us-east-1a", "us-east-1b"]
}

module "ec2" {
  source                = "../modules/ec2"
  ami                   = "ami-0a232144cf20a27a5" # Replace with your region's AMI
  instance_type         = "t2.micro"
  subnet_id             = module.vpc.public_subnet_ids[0]
  instance_name_prefix  = "demo-instance"
  instance_count        = 2
}

