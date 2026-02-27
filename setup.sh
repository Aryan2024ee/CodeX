#!/usr/bin/env bash
set -e # exit immediately on error

echo "Starting Operation Sentinel setup..."

# 1. Install system-level dependencies (if any)
# sudo apt-get install -y <package>

# 2. Install project dependencies
npm install

# 3. Environment setup
cp .env.example .env || true

# 4. Database/migrations
# npm run migrate

echo "Setup complete."