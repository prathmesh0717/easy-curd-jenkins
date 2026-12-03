resource "aws_vpc" "Demo" {
  cidr_block           = var.vpc_cidr_block
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "vpc-TF"
  }
}
resource "aws_subnet" "pub" {
  vpc_id                  = aws_vpc.Demo.id
  cidr_block              = var.aws_subnet
  availability_zone       = var.aws_az[0]
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-subnet"
  }
}
resource "aws_subnet" "pub2" {
  vpc_id                  = aws_vpc.Demo.id
  cidr_block              = var.aws_subnet_2
  availability_zone       = var.aws_az[1]
  map_public_ip_on_launch = true

  tags = {
    Name = "Public-subnet-2"
  }
}
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.Demo.id
  tags = {
    Name = "igw-var"
  }
}
resource "aws_route_table" "RT-PUB" {
  vpc_id = aws_vpc.Demo.id
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id
  }
}
resource "aws_route_table_association" "RT" {
  subnet_id      = aws_subnet.pub.id
  route_table_id = aws_route_table.RT-PUB.id

}
resource "aws_route_table_association" "RT2" {
  subnet_id      = aws_subnet.pub2.id
  route_table_id = aws_route_table.RT-PUB.id
}
resource "aws_security_group" "var_sg" {
  name   = "dev-sg"
  vpc_id = aws_vpc.Demo.id

  ingress {
    from_port   = var.sg_ports[0]
    to_port     = var.sg_ports[0]
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = var.sg_ports[1]
    to_port     = var.sg_ports[1]
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = var.sg_ports[2]
    to_port     = var.sg_ports[2]
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = var.sg_ports[3]
    to_port     = var.sg_ports[3]
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port   = var.sg_ports[4]
    to_port     = var.sg_ports[4]
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port   = var.sg_ports[5]
    to_port     = var.sg_ports[5]
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "vm-1" {
  ami                    = data.aws_ami.os_image.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.pub.id
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.var_sg.id]
  user_data              = file("${path.module}/install_tools.sh")

  iam_instance_profile        = aws_iam_instance_profile.jenkins.name
  user_data_replace_on_change = true

  depends_on = [
    aws_iam_role_policy.jenkins_ssm,
    aws_route_table_association.RT
  ]

  tags = {
    Name = var.instance_tags.Name
  }

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }
}
resource "aws_instance" "vm-2" {
  ami                    = data.aws_ami.os_image.id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.pub.id
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.var_sg.id]
  user_data              = file("${path.module}/install_tools.sh")

  tags = {
    Name = var.instance_tags_agent.Name
  }

  root_block_device {
    volume_size = 30
    volume_type = "gp3"
  }
}
resource "aws_iam_role" "jenkins" {
  name = "jenkins-ec2-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Action    = "sts:AssumeRole"
      Principal = { Service = "ec2.amazonaws.com" }
    }]
  })
}

resource "aws_iam_role_policy" "jenkins_ssm" {
  name = "jenkins-put-password"
  role = aws_iam_role.jenkins.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "ssm:PutParameter"
      Resource = "arn:aws:ssm:us-east-1:*:parameter/jenkins/*"
    }]
  })
}

resource "aws_iam_instance_profile" "jenkins" {
  name = "jenkins-ec2-profile"
  role = aws_iam_role.jenkins.name
}
