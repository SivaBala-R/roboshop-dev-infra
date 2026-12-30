terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
    }
  }

  # remote state storage location
  backend "s3" {
    bucket         = "roboshop-infra-bucket"
    key            = "roboshop-databases.tfstate"
    region         = "ap-southeast-2"
    encrypt        = true
    use_lockfile   = true # Enables native S3 state locking (Terraform 1.10+)
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-southeast-2"
}