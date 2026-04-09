#!/bin/bash
# ============================================================
# OmniCart Backup Verification Script
# Checks latest RDS snapshots exist and are within 24 hours
# ============================================================
set -euo pipefail

ENV=${1:-prod}
REGION=${AWS_REGION:-us-east-1}
DB_ID="omnicart-${ENV}-postgres"
MAX_AGE_HOURS=24
FAILED=0

echo "=== OmniCart Backup Verification — ${DB_ID} ==="

LATEST=$(aws rds describe-db-snapshots \
  --db-instance-identifier "$DB_ID" \
  --query 'reverse(sort_by(DBSnapshots, &SnapshotCreateTime))[0]' \
  --output json --region "$REGION")

SNAPSHOT_ID=$(echo "$LATEST" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('DBSnapshotIdentifier','none'))")
SNAPSHOT_TIME=$(echo "$LATEST" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('SnapshotCreateTime','none'))")
STATUS=$(echo "$LATEST" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('Status','none'))")

echo "Latest snapshot: $SNAPSHOT_ID"
echo "Created at:      $SNAPSHOT_TIME"
echo "Status:          $STATUS"

if [[ "$STATUS" != "available" ]]; then
  echo "[✗] Snapshot not available!"
  FAILED=1
else
  AGE_HOURS=$(python3 -c "
from datetime import datetime, timezone
ts = datetime.fromisoformat('${SNAPSHOT_TIME}'.replace('Z','+00:00'))
now = datetime.now(timezone.utc)
print(int((now - ts).total_seconds() / 3600))
")
  if [[ "$AGE_HOURS" -gt "$MAX_AGE_HOURS" ]]; then
    echo "[✗] Backup is ${AGE_HOURS}h old — exceeds ${MAX_AGE_HOURS}h threshold!"
    FAILED=1
  else
    echo "[✔] Backup is ${AGE_HOURS}h old — within threshold"
  fi
fi

exit $FAILED
