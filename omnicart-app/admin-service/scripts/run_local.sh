#!/bin/bash
# Run admin service locally
set -e
echo "Starting OmniCart Admin Service locally..."
export $(cat .env | xargs)
python src/app.py
