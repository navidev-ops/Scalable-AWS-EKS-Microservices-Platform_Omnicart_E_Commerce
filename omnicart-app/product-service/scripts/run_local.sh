#!/bin/bash
# Run product service locally
set -e
echo "Starting OmniCart Product Service locally..."
export $(cat .env | xargs)
python src/app.py
