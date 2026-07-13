############################################
# Security Group
############################################

resource "aws_security_group" "ec2" {

  name        = var.security_group_name
  description = "Security Group for EC2"
  vpc_id      = var.vpc_id

  tags = {
    Name        = var.security_group_name
    Environment = var.environment
  }
}

############################################
# SSH
############################################

resource "aws_vpc_security_group_ingress_rule" "ssh" {

  security_group_id = aws_security_group.ec2.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 22
  to_port   = 22

  ip_protocol = "tcp"

  description = "Allow SSH"
}

############################################
# HTTP
############################################

resource "aws_vpc_security_group_ingress_rule" "http" {

  security_group_id = aws_security_group.ec2.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 80
  to_port   = 80

  ip_protocol = "tcp"

  description = "Allow HTTP"
}

############################################
# HTTPS
############################################

resource "aws_vpc_security_group_ingress_rule" "https" {

  security_group_id = aws_security_group.ec2.id

  cidr_ipv4 = "0.0.0.0/0"

  from_port = 443
  to_port   = 443

  ip_protocol = "tcp"

  description = "Allow HTTPS"
}

############################################
# Outbound Traffic
############################################

resource "aws_vpc_security_group_egress_rule" "all" {

  security_group_id = aws_security_group.ec2.id

  cidr_ipv4 = "0.0.0.0/0"

  ip_protocol = "-1"

  description = "Allow all outbound traffic"
}