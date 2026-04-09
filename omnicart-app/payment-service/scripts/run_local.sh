#!/bin/bash
# Run payment service locally
set -e
echo "Starting OmniCart Payment Service locally..."
export $(cat .env | xargs)
python src/app.py
