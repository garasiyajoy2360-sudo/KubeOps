output "vpc_id" {
  description = "KubeOps VPC ID"
  value       = aws_vpc.kubeops_vpc.id
}

output "vpc_cidr" {
  description = "KubeOps VPC CIDR"
  value       = aws_vpc.kubeops_vpc.cidr_block
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = aws_subnet.public_subnets[*].id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.kubeops_igw.id
}

output "security_group_id" {
  description = "KubeOps Security Group ID"
  value       = aws_security_group.kubeops_sg.id
}
