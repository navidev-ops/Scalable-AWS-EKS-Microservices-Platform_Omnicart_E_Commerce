#!/bin/bash
# ============================================================
# OmniCart Blue/Green Deployment Script
# ============================================================
set -euo pipefail

SERVICE=$1
ENV=$2
TAG=$3
NAMESPACE="omnicart-${ENV}"

CURRENT=$(kubectl get service "${SERVICE}-service" -n "$NAMESPACE" \
  -o jsonpath='{.spec.selector.slot}' 2>/dev/null || echo "blue")
NEW_SLOT=$([[ "$CURRENT" == "blue" ]] && echo "green" || echo "blue")

echo "=== Blue/Green Deploy: ${SERVICE} | ${CURRENT} → ${NEW_SLOT} ==="

# Deploy to new slot
helm upgrade --install "${SERVICE}-${NEW_SLOT}" \
  "../omnicart-helm-charts/charts/${SERVICE}-service" \
  --namespace "$NAMESPACE" \
  --set "image.tag=${TAG}" \
  --set "slot=${NEW_SLOT}" \
  --wait --timeout=5m

# Verify new slot health
echo "→ Verifying new slot (${NEW_SLOT})..."
sleep 15
NEW_POD=$(kubectl get pods -n "$NAMESPACE" -l "slot=${NEW_SLOT}" \
  -o jsonpath='{.items[0].metadata.name}')
kubectl exec -n "$NAMESPACE" "$NEW_POD" -- \
  curl -sf http://localhost/health | grep '"status":"healthy"'

# Shift traffic
echo "→ Shifting traffic to ${NEW_SLOT}..."
kubectl patch service "${SERVICE}-service" -n "$NAMESPACE" \
  -p "{\"spec\":{\"selector\":{\"slot\":\"${NEW_SLOT}\"}}}"

# Cleanup old slot
echo "→ Cleaning up ${CURRENT} slot..."
helm uninstall "${SERVICE}-${CURRENT}" -n "$NAMESPACE" || true

echo "✔ Blue/Green deploy complete: traffic now on ${NEW_SLOT}"
