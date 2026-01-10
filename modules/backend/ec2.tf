data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_key_pair" "key_pair" {
  key_name   = "terraform-key-pair"
  public_key = var.public_key
}

resource "aws_instance" "nat" {
  # Amazon Linux 2023, arm64
  ami                    = "ami-01b04c8bf1b7e7e07"
  instance_type          = "t4g.micro"
  availability_zone      = data.aws_availability_zones.available.names[0]
  vpc_security_group_ids = [aws_security_group.nat.id]
  subnet_id              = aws_subnet.public1.id
  key_name               = aws_key_pair.key_pair.key_name
  associate_public_ip_address = true
  source_dest_check      = false
  user_data              = file("iptable-nat.sh")

  tags = {
    Name = "nat"
  }
}

resource "aws_instance" "bastion" {
  # Amazon Linux 2023, arm64
  ami                    = "ami-01b04c8bf1b7e7e07"
  instance_type          = "t4g.micro"
  availability_zone      = data.aws_availability_zones.available.names[0]
  vpc_security_group_ids = [aws_security_group.bastion.id]
  subnet_id              = aws_subnet.public1.id
  key_name               = aws_key_pair.key_pair.key_name
  associate_public_ip_address = true

  tags = {
    Name = "bastion"
  }
}

resource "aws_instance" "app" {
  # Ubuntu, 24.04, arm64
  ami                    = "ami-02f607855bfce66b6"
  instance_type          = "t4g.micro"
  availability_zone      = data.aws_availability_zones.available.names[0]
  vpc_security_group_ids = [aws_security_group.private.id]
  subnet_id              = aws_subnet.private1.id
  key_name               = aws_key_pair.key_pair.key_name
  iam_instance_profile   = aws_iam_instance_profile.deploy.name
  user_data              = file("ssm-agent.sh")

  tags = {
    Name = "souflair"
  }
}

resource "aws_instance" "app2" {
  # Ubuntu, 24.04, arm64
  ami                    = "ami-02f607855bfce66b6"
  instance_type          = "t4g.micro"
  availability_zone      = data.aws_availability_zones.available.names[1]
  vpc_security_group_ids = [aws_security_group.private.id]
  subnet_id              = aws_subnet.private2.id
  key_name               = aws_key_pair.key_pair.key_name
  iam_instance_profile   = aws_iam_instance_profile.deploy.name
  user_data              = file("ssm-agent.sh")

  tags = {
    Name = "souflair"
  }
}
