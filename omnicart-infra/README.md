# OmniCart — Infrastructure (Terraform)

All AWS infrastructure defined as code.

## Structure
```
modules/          # Reusable Terraform modules
  vpc/            # VPC, subnets, IGW, NAT Gateway
  eks/            # Amazon EKS cluster + node groups
  rds/            # PostgreSQL RDS (multi-AZ, encrypted)
  s3/             # S3 buckets (frontend, backups, logs)
  iam/            # IAM roles and policies
  alb/            # Application Load Balancer
  ecr/            # Elastic Container Registry
  kms/            # KMS keys
  secrets/        # Secrets Manager + Parameter Store
  cloudwatch/     # CloudWatch dashboards + alarms
environments/     # Per-env tfvars
  dev/
  qa/
  staging/
  prod/
```

## Usage
```bash
cd environments/dev
terraform init
terraform plan -var-file=terraform.tfvars
terraform apply -var-file=terraform.tfvars
```
