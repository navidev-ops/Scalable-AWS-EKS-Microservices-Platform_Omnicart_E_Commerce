#!/bin/bash
# Create Kubernetes namespaces for all OmniCart environments
set -e
for NS in omnicart-dev omnicart-qa omnicart-staging omnicart-prod; do
  kubectl create namespace $NS --dry-run=client -o yaml | kubectl apply -f -
  kubectl label namespace $NS project=omnicart --overwrite
  echo "Namespace $NS ready"
done
