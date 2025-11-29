# 1. Generate a JSON string containing the database credentials
locals {
  db_secret_json = jsonencode({
    username = aws_db_instance.cloudzenia_rds.username
    password = var.db_master_password # Using the securely provided password
    host     = aws_db_instance.cloudzenia_rds.address
    port     = aws_db_instance.cloudzenia_rds.port
    dbname   = aws_db_instance.cloudzenia_rds.db_name
  })
}

# 2. Create the Secrets Manager Secret resource
resource "aws_secretsmanager_secret" "db_credentials" {
  name                    = "${var.project_tag}/rds/db-credentials"
  description             = "Database credentials for the ${var.project_tag} application."
  recovery_window_in_days = 0 # Forces immediate deletion for safe cleanup; increase for production.
  tags = {
    Name    = "${var.project_tag} DB Secret"
    Project = var.project_tag
  }
}

# 3. Store the actual value (the JSON string) in a Secret Version
resource "aws_secretsmanager_secret_version" "db_credentials_version" {
  secret_id     = aws_secretsmanager_secret.db_credentials.id
  secret_string = local.db_secret_json
}