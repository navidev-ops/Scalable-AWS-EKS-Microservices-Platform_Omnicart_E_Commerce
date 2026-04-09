#!/bin/bash
# Run user service locally
set -e
echo "Starting OmniCart User Service locally..."
export $(cat .env | xargs)
python src/app.py
