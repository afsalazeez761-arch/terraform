variable "aws_region" {
  default = "ap-south-1"
}

variable "vpc_cidr" {
  default = "172.28.0.0/20"
}

variable "public_subnet_cidr" {
  default = "172.28.1.0/24"
}

variable "private_subnet_cidr" {
  default = "172.28.2.0/24"
}

