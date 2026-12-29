data "aws_ami" "windows" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["Windows_Server-2022-English-Full-Base-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_security_group" "ec2_sg" {
  name        = "mynextplan-private-ec2-sg"
  description = "Security group for private EC2"
  vpc_id      = "vpc-05466af4746d60d1e"

  ingress {
    description = "Allow RDP from Bastion"
    from_port   = 3389
    to_port     = 3389
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.10/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "mynextplan-private-ec2-sg"
  }
}

resource "aws_instance" "app_server" {
  ami                         = data.aws_ami.windows.id
  instance_type               = "t3.micro"
  subnet_id                   = var.subnet_id
  associate_public_ip_address = false

  vpc_security_group_ids = [
    aws_security_group.ec2_sg.id
  ]

  iam_instance_profile = "Terraform-EC2-SSM-Profile"

  metadata_options {
    http_tokens = "required"
  }

  tags = {
    Name = "mynextplan-private-ec2"
  }
}
