# Define the required Terraform version and providers
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    # Used for generating a secure, random password for the database
    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  # We will use the region defined in the variables file (e.g., us-east-1)
  region = var.aws_region
}