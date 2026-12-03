# Private subnets for RDS (needs at least 2 availability zones)
resource "aws_subnet" "db" {
  count             = length(var.db_subnet_cidrs)
  vpc_id            = aws_vpc.Demo.id
  cidr_block        = var.db_subnet_cidrs[count.index]
  availability_zone = var.aws_az[count.index]

  tags = {
    Name = "Private-db-subnet-${count.index + 1}"
  }
}

resource "aws_db_subnet_group" "db_subnet_group" {
  name       = "dev-db-subnet-group"
  subnet_ids = aws_subnet.db[*].id

  tags = {
    Name = "dev-db-subnet-group"
  }
}

# Database security group: EC2 (dev-sg) and EKS pods can reach MariaDB
resource "aws_security_group" "db_sg" {
  name   = "dev-db-sg"
  vpc_id = aws_vpc.Demo.id

  ingress {
    from_port = var.db_port
    to_port   = var.db_port
    protocol  = "tcp"
    security_groups = [
      aws_security_group.var_sg.id,
      aws_eks_cluster.dev.vpc_config[0].cluster_security_group_id
    ]
  }

  tags = {
    Name = "dev-db-sg"
  }
}

resource "aws_db_instance" "mariadb" {
  identifier     = "dev-mariadb"
  engine         = "mariadb"
  engine_version = var.db_engine_version
  instance_class = var.db_instance_class

  allocated_storage = var.db_allocated_storage
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = var.db_name
  username = var.db_username
  password = var.db_password
  port     = var.db_port

  db_subnet_group_name   = aws_db_subnet_group.db_subnet_group.name
  vpc_security_group_ids = [aws_security_group.db_sg.id]
  publicly_accessible    = false
  multi_az               = false

  # Dev settings: change these for production
  backup_retention_period = 1
  skip_final_snapshot     = true
  deletion_protection     = false

  tags = {
    Name = "dev-mariadb"
  }
}
