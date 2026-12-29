output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.jammu.id
}

output "public_subnet_id" {
  description = "Public Subnet ID"
  value       = aws_subnet.subnet_1.id
}

output "private_subnet_id" {
  description = "Private Subnet ID"
  value       = aws_subnet.subnet_2.id
}

output "internet_gateway_id" {
  description = "Internet Gateway ID"
  value       = aws_internet_gateway.igw.id
}


