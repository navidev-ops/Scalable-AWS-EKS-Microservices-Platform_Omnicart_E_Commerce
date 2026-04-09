#!/bin/bash
# Run search service locally
set -e
echo "Starting OmniCart Search Service locally..."
export $(cat .env | xargs)
python src/app.py
