#!/bin/bash
# Run cart service locally
set -e
echo "Starting OmniCart Cart Service locally..."
export $(cat .env | xargs)
python src/app.py
