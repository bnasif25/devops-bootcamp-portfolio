variable "ami_id" {}
variable "subnet_id" {}
variable "sg_id" {}
variable "env" {}

resource "aws_instance" "server" {
  ami                    = var.ami_id
  instance_type          = "t2.micro"
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.sg_id]
  availability_zone      = "eu-central-1a"

  tags = { Name = "${var.env}-server" }
}

output "public_ip" { value = aws_instance.server.public_ip }
