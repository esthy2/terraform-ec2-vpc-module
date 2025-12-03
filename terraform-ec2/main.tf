terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.0.0"
    }
  }
}
provider "aws" {
  region = var.region
}
# Loading our module
module "vpc" {
  source = "./modules/vpc-module"

  region              = var.region
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidr  = var.public_subnet_cidr
  private_subnet_cidr = var.private_subnet_cidr
  availability_zone   = var.availability_zone
}

# Use the subnet IDs from the VPC module to create EC2 instances
resource "aws_instance" "my_instance" {
  ami           = var.ami_id
  instance_type = "t2.micro"
  subnet_id     = module.vpc.public_subnet_id # Here we use the public subnet from the vpc module for EC2 instance
  tags = {
    Name = "my_ec2_instance"
  }
}