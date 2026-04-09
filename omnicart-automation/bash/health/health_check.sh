#!/bin/bash
# ============================================================
# OmniCart Health Check Script
# Checks all microservices health endpoints
# ============================================================
set -euo pipefail

NAMESPACE=${1:-omnicart-dev}
SERVICES=("user" "product" "cart" "order" "payment" "notification" "admin" "search")
PORTS=(8001 8002 8003 8004 8005 8006 8007 8008)
FAILED=()

echo "=== OmniCart Health Check — Namespace: $NAMESPACE ==="

for i in "${!SERVICES[@]}"; do
  SVC="${SERVICES[$i]}"
  PORT="${PORTS[$i]}"
  POD=$(kubectl get pods -n "$NAMESPACE" -l "app.kubernetes.io/name=${SVC}-service" \
        -o jsonpath='{.items[0].metadata.name}' 2>/dev/null || echo "")

  if [[ -z "$POD" ]]; then
    echo "[✗] ${SVC}-service — No pod found"
    FAILED+=("$SVC")
    continue
  fi

  STATUS=$(kubectl exec -n "$NAMESPACE" "$POD" -- \
    curl -sf "http://localhost:${PORT}/health" 2>/dev/null | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('status','unknown'))" 2>/dev/null || echo "unreachable")

  if [[ "$STATUS" == "healthy" ]]; then
    echo "[✔] ${SVC}-service ($POD) — healthy"
  else
    echo "[✗] ${SVC}-service ($POD) — $STATUS"
    FAILED+=("$SVC")
  fi
done

echo ""
if [[ ${#FAILED[@]} -gt 0 ]]; then
  echo "FAILED services: ${FAILED[*]}"
  exit 1
else
  echo "All services healthy ✔"
fi
