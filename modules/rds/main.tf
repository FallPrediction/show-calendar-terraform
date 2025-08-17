data "aws_availability_zones" "available" {
  state = "available"
}

resource "aws_security_group" "rds" {
  name   = "rds-ingress"
  vpc_id = var.vpc_id

  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }

  egress {
    from_port   = 0
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["10.0.0.0/16"]
  }
}

resource "aws_subnet" "rds1" {
  vpc_id            = var.vpc_id
  cidr_block        = "10.0.208.0/20"
  availability_zone = data.aws_availability_zones.available.names[0]
}

resource "aws_subnet" "rds2" {
  vpc_id            = var.vpc_id
  cidr_block        = "10.0.240.0/20"
  availability_zone = data.aws_availability_zones.available.names[1]
}

resource "aws_db_subnet_group" "rds" {
  name       = "rds"
  subnet_ids = [aws_subnet.rds1.id, aws_subnet.rds2.id]
}

resource "aws_route_table" "rds" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "10.0.0.0/16"
    gateway_id = "local"
  }
}

resource "aws_route_table_association" "rds1" {
  subnet_id      = aws_subnet.rds1.id
  route_table_id = aws_route_table.rds.id
}

resource "aws_route_table_association" "rds2" {
  subnet_id      = aws_subnet.rds2.id
  route_table_id = aws_route_table.rds.id
}

resource "aws_db_instance" "default" {
  storage_type               = "gp3"
  allocated_storage          = 20
  db_name                    = "postgres"
  engine                     = "postgres"
  engine_version             = "17.4"
  auto_minor_version_upgrade = true
  instance_class             = "db.t4g.micro"
  username                   = "postgres"
  password                   = var.db_password
  skip_final_snapshot        = true
  multi_az                   = false
  db_subnet_group_name       = aws_db_subnet_group.rds.name
  vpc_security_group_ids     = [aws_security_group.rds.id]
}
