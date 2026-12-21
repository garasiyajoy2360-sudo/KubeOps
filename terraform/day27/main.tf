# Get available availability zones

data "aws_availability_zones" "available" {
  state = "available"
}

# Create VPC

resource "aws_vpc" "kubeops_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project_name}-vpc"
    Environment = "development"
    Project     = var.project_name
  }
}

# Create Public Subnets

resource "aws_subnet" "public_subnets" {
  count = length(var.public_subnet_cidrs)

  vpc_id                  = aws_vpc.kubeops_vpc.id
  cidr_block              = var.public_subnet_cidrs[count.index]
  availability_zone       = data.aws_availability_zones.available.names[count.index]
  map_public_ip_on_launch = true

  tags = {
    Name = "${var.project_name}-public-subnet-${count.index + 1}"
    Type = "Public"
  }
}

# Create Internet Gateway

resource "aws_internet_gateway" "kubeops_igw" {
  vpc_id = aws_vpc.kubeops_vpc.id

  tags = {
    Name = "${var.project_name}-igw"
  }
}

# Create Route Table

resource "aws_route_table" "public_route_table" {
  vpc_id = aws_vpc.kubeops_vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.kubeops_igw.id
  }

  tags = {
    Name = "${var.project_name}-public-rt"
  }
}

# Associate Route Table with Public Subnets

resource "aws_route_table_association" "public_association" {
  count = length(aws_subnet.public_subnets)

  subnet_id      = aws_subnet.public_subnets[count.index].id
  route_table_id = aws_route_table.public_route_table.id
}

# Create Security Group

resource "aws_security_group" "kubeops_sg" {
  name        = "${var.project_name}-security-group"
  description = "KubeOps infrastructure security group"
  vpc_id      = aws_vpc.kubeops_vpc.id

  # HTTP access

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # HTTPS access

  ingress {
    description = "HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Outbound traffic

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg"
  }
}
