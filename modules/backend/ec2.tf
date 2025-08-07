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
  vpc_security_group_ids = [aws_security_group.private.id]
  subnet_id              = aws_subnet.private.id
  key_name               = aws_key_pair.key_pair.key_name
  iam_instance_profile   = aws_iam_instance_profile.deploy.name
  user_data = <<-EOF
              #!/bin/bash
              sudo snap start amazon-ssm-agent
              sudo apt install ruby-full
              cd /home/ubuntu
              wget https://aws-codedeploy-ap-south-1.s3.ap-south-1.amazonaws.com/latest/install
              chmod +x ./install
              sudo ./install auto
              systemctl start codedeploy-agent
              EOF

  tags = {
    Name = "souflair"
  }
}
