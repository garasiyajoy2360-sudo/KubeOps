# Day 27 - Terraform and AWS Infrastructure

## Objective

Provision AWS infrastructure using Terraform.

## AWS Configuration

- AWS Account: 783419536544
- AWS Profile: kubeops
- AWS Region: ap-southeast-2
- Project: KubeOps

## Terraform Concepts Covered

- Infrastructure as Code
- Terraform providers
- Terraform variables
- Terraform resources
- Terraform outputs
- Terraform state
- Terraform init
- Terraform fmt
- Terraform validate
- Terraform plan
- Terraform apply
- Terraform destroy

## AWS Resources Created

- VPC
- Two public subnets
- Internet Gateway
- Route Table
- Route Table Associations
- Security Group

## Architecture

VPC CIDR: 10.0.0.0/16

Public Subnet 1: 10.0.1.0/24

Public Subnet 2: 10.0.2.0/24

## Cost Management

No EC2, EKS, NAT Gateway or other paid compute resources
were provisioned during this exercise.

## Result

AWS networking infrastructure successfully provisioned
and managed using Terraform.

## Next Steps

- Terraform remote state
- Terraform modules
- AWS infrastructure automation
- GitHub Actions Terraform pipeline
