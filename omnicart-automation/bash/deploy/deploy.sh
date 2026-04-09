#!/bin/bash
# ============================================================
# OmniCart Deployment Helper
# Builds, pushes to ECR, and deploys to EKS via Helm
# Usage: ./deploy.sh <service> <env> <tag>
# ============================================================
set -euo pipefail

SERVICE=$1
ENV=$2
TAG=${3:-$(git rev-parse --short HEAD)}
ACCOUNT_ID=$(aws sts get-caller-identity --query Account --output text)
REGION=${AWS_REGION:-us-east-1}
ECR_REPO="${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com/omnicart-${SERVICE}-service"

echo "=== OmniCart Deploy: ${SERVICE} → ${ENV} (tag: ${TAG}) ==="

# 1. Authenticate to ECR
echo "→ Authenticating to ECR..."
aws ecr get-login-password --region "$REGION" | \
  docker login --username AWS --password-stdin "${ACCOUNT_ID}.dkr.ecr.${REGION}.amazonaws.com"

# 2. Build Docker image
echo "→ Building image..."
docker build -t "${ECR_REPO}:${TAG}" \
  -t "${ECR_REPO}:latest" \
  "../omnicart-${SERVICE}-service/"

# 3. Push to ECR
echo "→ Pushing to ECR..."
docker push "${ECR_REPO}:${TAG}"
docker push "${ECR_REPO}:latest"

# 4. Update kubeconfig
echo "→ Updating kubeconfig..."
aws eks update-kubeconfig --name "omnicart-${ENV}-eks" --region "$REGION"

# 5. Helm deploy
echo "→ Deploying via Helm..."
helm upgrade --install "${SERVICE}-service" \
  "../omnicart-helm-charts/charts/${SERVICE}-service" \
  --namespace "omnicart-${ENV}" \
  --values "../omnicart-helm-charts/values/${ENV}/${SERVICE}-service.yaml" \
  --set "image.tag=${TAG}" \
  --wait --timeout=5m \
  --atomic

echo "✔ Deployed ${SERVICE}-service to omnicart-${ENV} (tag: ${TAG})"
