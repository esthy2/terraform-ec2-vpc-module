# Terraform EC2 + VPC Module Lab

This repo contains a hands-on Terraform lab where I practice building a **reusable local module** to provision AWS networking and compute resources.

The project demonstrates how to:

- Create a **VPC module** (local child module)
- Expose VPC & subnet details via **module outputs**
- Consume the module from a **root configuration**
- Launch an **EC2 instance** in the public subnet of that VPC

---

## Architecture Overview

Terraform builds the following resources:

- **VPC**
- **Public subnet**
- **Private subnet**
- **EC2 instance** in the public subnet

High-level flow:

1. Root module (`terraform-ec2/main.tf`) calls the local module `./modules/vpc-module`.
2. The VPC module creates:
   - 1 VPC
   - 1 public subnet
   - 1 private subnet
3. The root module then uses the `public_subnet_id` module output to create an EC2 instance.

---

## Repository Structure

```bash
terraform-ec2-vpc-module/
├── .gitignore
└── terraform-ec2/
    ├── main.tf          # Root module: provider, VPC module usage, EC2 instance
    ├── variables.tf     # Input variables (region, CIDRs, AMI, AZ)
    ├── outputs.tf       # Outputs for EC2 instance details
    └── modules/
        └── vpc-module/
            ├── main.tf      # VPC + public + private subnets
            ├── variables.tf # Inputs for VPC + subnets + AZ
            └── outputs.tf   # Public & private subnet IDs
```

## Prerequisites
To run this lab you need:
- **Terraform** v1.x installed
- An **AWS account**
- AWS credentials configured locally (for example with `aws configure)`
- A valid AMI ID for your region
(The default in ```variables.tf uses ```us-east-2.)

## How to Run the Lab
From the root of the repo:
```
cd terraform-ec2-vpc-module/terraform-ec2
```
## 1. Format the code
```
terraform fmt -recursive
```
## 2. Initialize the working directory
```
terraform init
```
This downloads the AWS provider and prepares the local module.
## 3. Validate the configuration
```
terraform validate
```
## 4. Review the execution plan
```
terraform plan
```
This shows which resources will be created (VPC, subnets, EC2 instance, etc.).
## 5. Apply the configuration
```
terraform apply --auto-approve
```

On success, Terraform will output:
`- ec2_instance_id`
`- ec2_instance_private_ip`

You can also open the **AWS Management Console** to verify:
- The VPC
- Public and private subnets
- EC2 instance running in the public subnet

## Clean Up
To avoid paying for unused resources, destroy everything when you’re done:
```
terraform destroy --auto-approve
```

## What This Lab Demonstrates
- Building a **local Terraform module** `(modules/vpc-module)`
- Passing variables from a root module into a child module
- **Exporting outputs** from the child module and consuming them in the root module
- Structuring Terraform projects for **reusability** and **readability**
This is part of my broader practice for cloud, DevOps, and CKA-style scenario work.

## Possible Improvements / Next Steps
Ideas for future enhancements:

- Add an **Internet Gateway*** and route tables for full public Internet access
- Add a **NAT Gateway** for the private subnet
- Attach **security groups** and SSH key pair for EC2
- Parameterize instance type and tags
- Turn this into a versioned **remote module** on a module registry or another repo

## Author
## Esther Egbe (EsthyTech)
- Cloud / DevOps Engineer & content creator
- YouTube: add your channel link here
- Website: add your site here (e.g. devopsproguides.com)
- LinkedIn: add your LinkedIn profile here

---


