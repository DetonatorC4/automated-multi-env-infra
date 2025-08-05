# key-pair
resource "aws_key_pair" "my_key" {
  key_name   = "${var.env}-key"
  public_key = file("automated-infra-key.pub")
  tags = {
    name        = "${var.env}-key"
    Environment = "${var.env}"
  }
}

# vpc
resource "aws_default_vpc" "default" {

}

# sg
resource "aws_security_group" "sg" {
  name   = "${var.env}-sg"
  vpc_id = aws_default_vpc.default.id

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow SSH traffic"
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTP traffic"
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "TCP"
    cidr_blocks = ["0.0.0.0/0"]
    description = "Allow HTTPS traffic"
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
    description = "All outgoing access"
  }

  tags = {
    name        = "${var.env}-sg"
    Environment = "${var.env}"
  }
}

resource "aws_instance" "ec2_instance" {
  count           = var.instance_count
  ami             = var.instance_ami_id
  instance_type   = var.instance_type
  key_name        = aws_key_pair.my_key.key_name
  security_groups = [aws_security_group.sg.name]


  root_block_device {
    volume_size = var.instance_volume_size
    volume_type = "gp3"
  }

  tags = {
    Name        = "${var.env}-instance"
    Environment = "${var.env}"
  }
}

