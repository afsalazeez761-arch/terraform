

# VPC

resource "aws_vpc" "jammu" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "custom-vpc"
  }
}


# INTERNET GATEWAY

resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.jammu.id

  tags = {
    Name = "custom-vpc-igw"
  }
}


# PUBLIC SUBNET

resource "aws_subnet" "subnet_1" {
  vpc_id                  = aws_vpc.jammu.id
  cidr_block              = var.public_subnet_cidr
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}


# PRIVATE SUBNET

resource "aws_subnet" "subnet_2" {
  vpc_id            = aws_vpc.jammu.id
  cidr_block        = var.private_subnet_cidr
  availability_zone = "${var.aws_region}b"

  tags = {
    Name = "private-subnet"
  }
}


# PUBLIC ROUTE TABLE

resource "aws_route_table" "route_1" {
  vpc_id = aws_vpc.jammu.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }

  tags = {
    Name = "public-route-table"
  }
}


# PRIVATE ROUTE TABLE

resource "aws_route_table" "route_2" {
  vpc_id = aws_vpc.jammu.id

  tags = {
    Name = "private-route-table"
  }
}


# PUBLIC ASSOCIATION

resource "aws_route_table_association" "associate_1" {
  subnet_id      = aws_subnet.subnet_1.id
  route_table_id = aws_route_table.route_1.id
}


# PRIVATE ASSOCIATION

resource "aws_route_table_association" "associate_2" {
  subnet_id      = aws_subnet.subnet_2.id
  route_table_id = aws_route_table.route_2.id
}
