variable "vpc_cidr" {}
variable "env" {}

resource "aws_vpc" "vpc" {
  cidr_block = var.vpc_cidr
  tags       = { Name = "${var.env}-vpc" }
}

resource "aws_subnet" "subnet" {
  vpc_id            = aws_vpc.vpc.id
  cidr_block        = "10.0.10.0/24"
  availability_zone = "eu-central-1a"
  tags              = { Name = "${var.env}-subnet" }
}

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.vpc.id
  tags   = { Name = "${var.env}-gw" }
}

resource "aws_route_table" "rt" {
  vpc_id = aws_vpc.vpc.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.gw.id
  }
}

resource "aws_route_table_association" "rtb" {
  subnet_id      = aws_subnet.subnet.id
  route_table_id = aws_route_table.rt.id
}

output "vpc_id"   { value = aws_vpc.vpc.id }
output "subnet_id" { value = aws_subnet.subnet.id }
