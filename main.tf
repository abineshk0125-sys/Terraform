terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

#  Security Group (allow SSH)
resource "aws_security_group" "ssh_access" 
  name = "allow-ssh"

  ingress {
    description = "SSH access"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]  # 

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

#  Ansible Control Node
resource "aws_instance" "ansible_control" {
  ami                    = "ami-0ec10929233384c7f"
  instance_type          = "t3.micro"
  key_name               = "demo-pair1"
  vpc_security_group_ids = [aws_security_group.ssh_access.id]

  tags = {
    Name = "Ansible-Control"
  }
}

#  Target Nodes
resource "aws_instance" "target_node" {
  count                  = 3
  ami                    = "ami-0ec10929233384c7f"
  instance_type          = "t3.micro"
  key_name               = "demo-pair1"
  vpc_security_group_ids = [aws_security_group.ssh_access.id]

  tags = {
    Name = "Target-${count.index + 1}"
  }
}
