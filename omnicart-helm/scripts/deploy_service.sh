#!/bin/bash
# Deploy a single OmniCart service to a given environment
# Usage: ./deploy_service.sh <service> <env> <image_tag>
set -e
SERVICE=$1; ENV=$2; TAG=${3:-latest}
if [[ -z "$SERVICE" || -z "$ENV" ]]; then
  echo "Usage: $0 <service> <env> [image_tag]"; exit 1
fi
NAMESPACE="omnicart-${ENV}"
echo "Deploying ${SERVICE}-service to ${NAMESPACE} (tag: ${TAG})"
helm upgrade --install "${SERVICE}-service" \
  "./charts/${SERVICE}-service" \
  --namespace "${NAMESPACE}" \
  --values "./values/${ENV}/${SERVICE}-service.yaml" \
  --set image.tag="${TAG}" \
  --wait --timeout=5m
echo "✔ ${SERVICE}-service deployed to ${NAMESPACE}"
