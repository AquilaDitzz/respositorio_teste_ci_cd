terraform {
  required_version = ">= 1.5.0"
}

resource "aws_vpc" "principal" {
  cidr_block = "10.0.0.0/16"
  
  tags = {
    Name = "vpc-lab-redes"
  }
}

resource "aws_security_group" "servidor_web" {
  name = "sg-servidor-web"
  description = "Libera SSH apenas a partir da VPN corporativa"
  vpc_id = aws_vpc.principal.id
  
  ingress {
    description = "SSH via VPN corporativa"
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["10.50.0.0/16"]
  }
  
  egress {
    description = "Saida restrita a rede interna da VPC"
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["10.0.0.0/16"]
  }
}
