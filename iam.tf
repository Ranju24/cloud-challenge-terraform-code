# 1. Define the IAM role that ECS Tasks will assume (Task Execution Role)
# This is typically needed by ECS to pull images and inject secrets/parameters.
resource "aws_iam_role" "ecs_task_role" {
  name               = "${var.project_tag}-ECSTaskRole"
  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        }
      },
    ]
  })

  tags = {
    Name    = "${var.project_tag} ECS Task Role"
    Project = var.project_tag
  }
}

# 2. Define the policy document that grants access to the specific Secret
data "aws_iam_policy_document" "secrets_read_policy" {
  statement {
    sid    = "AllowSecretsManagerRead"
    effect = "Allow"

    actions = [
      "secretsmanager:GetSecretValue",
      "secretsmanager:DescribeSecret",
    ]

    # Constrain access to only the database secret ARN
    resources = [
      aws_secretsmanager_secret.db_credentials.arn,
    ]
  }

  # Add KMS Decrypt permission if you were using a custom KMS key for the secret
  # For the default AWS/SecretsManager key, this is usually not required but can be added for completeness.
}

# 3. Create the IAM Policy for the Secret Read permissions
resource "aws_iam_policy" "ecs_secrets_policy" {
  name        = "${var.project_tag}-SecretsReadPolicy"
  description = "Allows ECS tasks to read the DB secret."
  policy      = data.aws_iam_policy_document.secrets_read_policy.json
}

# 4. Attach the policy to the ECS Task Role
resource "aws_iam_role_policy_attachment" "ecs_secrets_attach" {
  role       = aws_iam_role.ecs_task_role.name
  policy_arn = aws_iam_policy.ecs_secrets_policy.arn
}  #code
