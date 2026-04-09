# ============================================================
# OmniCart Platform - Root Terraform Configuration
# ============================================================
terraform {
  required_version = ">= 1.7.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.27"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.13"
    }
  }
  backend "s3" {
    bucket         = "omnicart-terraform-state"
    key            = "global/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "omnicart-terraform-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Project     = "OmniCart"
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# ── Module calls (wired per environment via tfvars) ──
module "vpc"        { source = "./modules/vpc";        env = var.environment; cidr_block = var.vpc_cidr }
module "iam"        { source = "./modules/iam";        env = var.environment }
module "s3"         { source = "./modules/s3";         env = var.environment; region = var.aws_region }
module "kms"        { source = "./modules/kms";        env = var.environment }
module "ecr"        { source = "./modules/ecr";        env = var.environment; services = var.services }
module "alb"        { source = "./modules/alb";        env = var.environment; vpc_id = module.vpc.vpc_id; public_subnet_ids = module.vpc.public_subnet_ids }
module "rds"        { source = "./modules/rds";        env = var.environment; vpc_id = module.vpc.vpc_id; private_subnet_ids = module.vpc.private_subnet_ids; kms_key_id = module.kms.key_id }
module "eks"        { source = "./modules/eks";        env = var.environment; vpc_id = module.vpc.vpc_id; private_subnet_ids = module.vpc.private_subnet_ids }
module "cloudwatch" { source = "./modules/cloudwatch"; env = var.environment }
module "secrets"    { source = "./modules/secrets";    env = var.environment; kms_key_id = module.kms.key_id }
