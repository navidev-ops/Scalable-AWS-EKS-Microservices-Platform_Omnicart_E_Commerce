#!/bin/bash
# ============================================================
# OmniCart Environment Bootstrap
# Sets up a new environment (dev/qa/staging/prod) from scratch
# ============================================================
set -euo pipefail

ENV=$1
REGION=${AWS_REGION:-us-east-1}
[[ -z "$ENV" ]] && { echo "Usage: $0 <env>"; exit 1; }

echo "=== OmniCart Bootstrap: ${ENV} ==="

# 1. Create Terraform state bucket if not exists
BUCKET="omnicart-terraform-state-${ENV}"
aws s3api create-bucket --bucket "$BUCKET" --region "$REGION" \
  --create-bucket-configuration LocationConstraint="$REGION" 2>/dev/null || true
aws s3api put-bucket-versioning --bucket "$BUCKET" \
  --versioning-configuration Status=Enabled
aws s3api put-bucket-encryption --bucket "$BUCKET" \
  --server-side-encryption-configuration '{"Rules":[{"ApplyServerSideEncryptionByDefault":{"SSEAlgorithm":"AES256"}}]}'
echo "→ Terraform state bucket ready: $BUCKET"

# 2. Create DynamoDB lock table
TABLE="omnicart-terraform-locks"
aws dynamodb create-table \
  --table-name "$TABLE" \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST \
  --region "$REGION" 2>/dev/null || true
echo "→ DynamoDB lock table ready: $TABLE"

# 3. Apply Terraform
cd "../../omnicart-infra"
terraform init -backend-config="bucket=${BUCKET}" -backend-config="region=${REGION}"
terraform apply -var-file="environments/${ENV}/terraform.tfvars" -auto-approve
cd -

# 4. Create K8s namespaces
aws eks update-kubeconfig --name "omnicart-${ENV}-eks" --region "$REGION"
../omnicart-helm-charts/scripts/create_namespaces.sh

echo "✔ Environment ${ENV} bootstrapped successfully"
