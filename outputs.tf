# Export the RDS endpoint and the Secret ARN
output "rds_endpoint" {
  description = "The DNS endpoint for the RDS instance."
  value       = aws_db_instance.cloudzenia_rds.address
}

output "db_secret_arn" {
  description = "The ARN of the Secrets Manager secret containing DB credentials."
  value       = aws_secretsmanager_secret.db_credentials.arn
}

output "ecs_task_role_arn" {
  description = "The ARN of the IAM role for the ECS Task Execution."
  value       = aws_iam_role.ecs_task_role.arn
}