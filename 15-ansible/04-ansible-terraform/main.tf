provider "aws" {
  region = "eu-central-1"
}

variable "ssh_private_key_file" {
  default = "~/.ssh/id_rsa"
}

resource "aws_instance" "myapp" {
  ami           = "ami-0a1ee2fb28fe05df3" # ubuntu
  instance_type = "t2.micro"

  tags = {
    Name = "ansible-docker"
  }

  provisioner "local-exec" {
    command = "sleep 30 && ansible-playbook --inventory ${self.public_ip}, --private-key ${var.ssh_private_key_file} --user ubuntu deploy-docker.yaml"
  }
}

output "instance_ip" {
  value = aws_instance.myapp.public_ip
}
