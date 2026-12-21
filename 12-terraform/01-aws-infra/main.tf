provider "aws" {
  region = "eu-central-1"
}

variable "ami_id" {
  default = "ami-0a1ee2fb28fe05df3" # ubuntu
}

variable "key_name" {
  default = "myapp-key"
}

resource "aws_vpc" "myapp-vpc" {
  cidr_block = "10.0.0.0/16"
  tags = { Name = "myapp-vpc" }
}

resource "aws_subnet" "myapp-subnet-1" {
  vpc_id            = aws_vpc.myapp-vpc.id
  cidr_block        = "10.0.10.0/24"
  availability_zone = "eu-central-1a"
  tags = { Name = "myapp-subnet-1" }
}

resource "aws_internet_gateway" "myapp-gw" {
  vpc_id = aws_vpc.myapp-vpc.id
  tags = { Name = "myapp-gw" }
}

resource "aws_route_table" "myapp-route-table" {
  vpc_id = aws_vpc.myapp-vpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.myapp-gw.id
  }

  tags = { Name = "myapp-route-table" }
}

resource "aws_route_table_association" "myapp-rtb-subnet" {
  subnet_id      = aws_subnet.myapp-subnet-1.id
  route_table_id = aws_route_table.myapp-route-table.id
}

resource "aws_security_group" "myapp-sg" {
  name   = "myapp-sg"
  vpc_id = aws_vpc.myapp-vpc.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 8080
    to_port     = 8080
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = { Name = "myapp-sg" }
}

resource "aws_instance" "myapp-server" {
  ami                         = var.ami_id
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.myapp-subnet-1.id
  vpc_security_group_ids      = [aws_security_group.myapp-sg.id]
  availability_zone           = "eu-central-1a"
  associate_public_ip_address = true
  key_name                    = var.key_name

  tags = { Name = "myapp-server" }
}

output "server_ip" {
  value = aws_instance.myapp-server.public_ip
}
