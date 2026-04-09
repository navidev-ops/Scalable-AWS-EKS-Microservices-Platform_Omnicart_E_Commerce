#!/bin/bash
# Run notification service locally
set -e
echo "Starting OmniCart Notification Service locally..."
export $(cat .env | xargs)
python src/app.py
