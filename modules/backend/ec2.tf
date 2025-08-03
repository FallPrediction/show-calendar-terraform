data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_key_pair" "key_pair" {
  key_name   = "terraform-key-pair"
  public_key = var.public_key
}

resource "aws_instance" "app" {
  # Ubuntu, 24.04, arm64
  ami                    = "ami-02f607855bfce66b6"
  instance_type          = "t4g.micro"
  availability_zone      = data.aws_availability_zones.available.names[0]
  vpc_security_group_ids = [aws_security_group.public.id]
  subnet_id              = aws_subnet.public.id
  key_name               = aws_key_pair.key_pair.key_name
  iam_instance_profile   = aws_iam_instance_profile.deploy.name

  tags = {
    Name = "souflair"
  }
}

resource "aws_eip" "app_ip" {
  instance = aws_instance.app.id
  domain   = "vpc"
}
