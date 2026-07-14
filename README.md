# Terraform AWS Basics

## Overview
This project provisions AWS infrastructure using Terraform for ABC Cloud Solutions.
It replaces manual AWS Console resource creation with Infrastructure as Code (IaC).

## Resources Created
- **3 IAM Users:** developer1, developer2, developer3
- **1 S3 Bucket:** ebubechukwu-abc-cloud-dev-bucket-2026
  - Versioning: Enabled
  - Tags: Environment=Development, Owner=Ebubechukwu Ogbonna

## Prerequisites
- Terraform v1.0+
- AWS CLI configured with valid credentials
- AWS account with IAM and S3 permissions

## Usage

### Initialize Terraform
```bash
terraform init
```

### Preview changes
```bash
terraform plan
```

### Apply changes
```bash
terraform apply
```

### Destroy resources
```bash
terraform destroy
```

## Project Structure

```
terraform-aws-basics/
├── main.tf        # Main configuration (provider, resources)
├── README.md      # Project documentation
└── .gitignore     # Excludes sensitive/generated files
```

## Security Notes
- AWS credentials are never stored in this repository
- .terraform/ directory is excluded via .gitignore
- terraform.tfstate files are excluded via .gitignore

## Author
Ebubechukwu Ogbonna
