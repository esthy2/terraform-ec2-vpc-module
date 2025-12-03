variable "region" {
  description = "AWS region"
  default     = "us-east-2"
}

variable "ami_id" {
  description = "AMI ID for EC2 instances"
  default     = "ami-02ca28e7c7b8f8be1"
  # You can provide a default value or mark it as required depending on your use case
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidr" {
  description = "CIDR block for the public subnet"
  default     = "10.0.1.0/24"
}

variable "private_subnet_cidr" {
  description = "CIDR block for the private subnet"
  default     = "10.0.2.0/24"
}

variable "availability_zone" {
  description = "Availability zone for the subnets"
  default     = "us-east-2a"
}