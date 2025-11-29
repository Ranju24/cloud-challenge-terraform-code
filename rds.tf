# 1. RDS DB Subnet Group
# Required to launch the RDS instance into your private subnets
resource "aws_db_subnet_group" "rds_subnet_group" {
  name       = "${var.db_instance_identifier}-sng"
  subnet_ids = var.private_subnet_ids
  tags = {
    Name    = "${var.project_tag} RDS Subnet Group"
    Project = var.project_tag
  }
}

# 2. RDS DB Instance (PostgreSQL)
resource "aws_db_instance" "cloudzenia_rds" {
  # --- Identity & Configuration ---
  identifier              = var.db_instance_identifier
  engine                  = "postgres"
  engine_version          = "18.1" 
  instance_class          = "db.t3.micro"
  allocated_storage       = 20
  storage_type            = "gp3"
  multi_az                = false

  # --- Credentials & Networking ---
  username                = var.db_master_username
  password                = var.db_master_password
  db_name                 = var.db_name
  vpc_security_group_ids  = [var.rds_sg_id]
  db_subnet_group_name    = aws_db_subnet_group.rds_subnet_group.name

  # --- Maintenance & Backup ---
  skip_final_snapshot     = true # Set to false for production
  publicly_accessible     = false
  backup_retention_period = 7
  tags = {
    Name    = "${var.project_tag} RDS Instance"
    Project = var.project_tag
  }
}