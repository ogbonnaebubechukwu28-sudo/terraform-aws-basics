terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

# IAM Users
resource "aws_iam_user" "developer1" {
  name = "developer1"
}

resource "aws_iam_user" "developer2" {
  name = "developer2"
}

resource "aws_iam_user" "developer3" {
  name = "developer3"
}

# S3 Bucket
resource "aws_s3_bucket" "main" {
  bucket = "ebubechukwu-abc-cloud-dev-bucket-2026"

  tags = {
    Environment = "Development"
    Owner       = "Ebubechukwu Ogbonna"
  }
}

# Enable bucket versioning
resource "aws_s3_bucket_versioning" "main" {
  bucket = aws_s3_bucket.main.id

  versioning_configuration {
    status = "Enabled"
  }
}
