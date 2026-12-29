# EC2 INSTANCE TYPE

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}


# UBUNTU AMI

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}


# PUBLIC EC2 INSTANCE

resource "aws_instance" "public_ec2" {
  ami                         = data.aws_ami.ubuntu.id
  instance_type               = var.instance_type
  subnet_id                   = aws_subnet.subnet_1.id
  associate_public_ip_address = true

  tags = {
    Name = "public-ec2"
  }
}


# PRIVATE EC2 INSTANCE

resource "aws_instance" "private_ec2" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  subnet_id     = aws_subnet.subnet_2.id

  tags = {
    Name = "private-ec2"
  }
}
