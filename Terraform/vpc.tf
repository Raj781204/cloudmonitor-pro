#VPC
resource "aws_vpc" "myvpc" {
  cidr_block       = var.cidr_vpc
  instance_tenancy = "default"

  tags = {
    Name = "project-vpc"
  }
}

# IGW
resource "aws_internet_gateway" "tigw" {
  vpc_id = aws_vpc.myvpc.id

  tags = {
    Name = "main"
  }
}

#SUBNET
#Pub subnet -1
resource "aws_subnet" "pubsub_a" {
  vpc_id   = aws_vpc.myvpc.id
  cidr_block  = var.subpub1
  availability_zone = var.az_sub_pub1
 }
 
 #ROUTE TABLE
#PUB-RT-1
resource "aws_route_table" "pubrt1" {
  vpc_id = aws_vpc.myvpc.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.tigw.id
  }

  tags = {
    Name = "RT-PUBRT-1"
  }
}


# ASCPUB-SUB-1
resource "aws_route_table_association" "pubasc1" {
  subnet_id      = aws_subnet.pubsub_a.id
  route_table_id = aws_route_table.pubrt1.id
}

#SEG
#pub-seg
resource "aws_security_group" "pub-seg" {
  name        = "pub-seg"
  description = "Allow TLS inbound traffic"
  vpc_id      = aws_vpc.myvpc.id

  ingress {
    description      = "http"
    from_port        = 80
    to_port          = 80
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]       #("10.0.1.0/26")
  }
  
    ingress {
    description      = "http"
    from_port        = 3000
    to_port          = 3000
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]       #("10.0.1.0/26")
  }
  
    ingress {
    description      = "http"
    from_port        = 9090
    to_port          = 9090
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]       #("10.0.1.0/26")
  }
    ingress {
    description      = "http"
    from_port        = 9100
    to_port          = 9100
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]       
  }
  
    ingress {
    description      = "ssh"
    from_port        = 22
    to_port          = 22
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]      #("10.0.1.0/26")
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = {
    Name = "pub-seg"
  }
}
