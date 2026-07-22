#key pair

resource "aws_key_pair" "my_ec2_pair" {
  key_name   = "terra-autoserver-key"
  public_key = file("/home/ubuntu/terra-autoserver-key.pub")
}

#EC2 instance
data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}


#VPC

resource "aws_default_vpc" "default" {
  tags = {
    Name = "Default VPC"
  }
}

#security Group

resource "aws_security_group" "my_ec2_sg"{
  name = "terra-auto-sg"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id = aws_default_vpc.default.id

  tags = {
    Name = "allow tls"
