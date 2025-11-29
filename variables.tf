# --- AWS Configuration ---
variable "aws_region" {
  description = "The AWS region where resources will be deployed."
  type        = string
  default     = "us-east-1" # Set your desired region
}

# --- Networking Variables (IDs from Manual VPC Setup) ---
variable "vpc_id" {
  description = "The ID of the existing VPC."
  type        = string
}

variable "private_subnet_ids" {
  description = "A list of private subnet IDs for the RDS database."
  type        = list(string)
}

variable "rds_sg_id" {
  description = "The ID of the manually created Security Group for RDS (e.g., cloudzenia-rds-sg)."
  type        = string
}

# --- Database Credentials & Configuration ---
variable "db_instance_identifier" {
  description = "The unique name for the RDS DB instance."
  type        = string
  default     = "cloudzenia-db"
}

variable "db_name" {
  description = "The name of the initial database to be created."
  type        = string
  default     = "cloudzeniadb"
}

variable "db_master_username" {
  description = "Master database username."
  type        = string
  default     = "dbmaster"
}

# IMPORTANT: The actual password should be set in terraform.tfvars and kept secure.
variable "db_master_password" {
  description = "Master database password."
  type        = string
  sensitive   = true
}

# --- Tagging ---
variable "project_tag" {
  description = "The project name tag to apply to resources."
  type        = string
  default     = "Cloudzenia"
}