#!/bin/bash
# Run order service locally
set -e
echo "Starting OmniCart Order Service locally..."
export $(cat .env | xargs)
python src/app.py
