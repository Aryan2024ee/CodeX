#!/usr/bin/env bash
set -e # exit immediately on error

echo "Booting up Operation Sentinel..."

# 1. Start the server / dev server
npm run start 

# The script should print something like:
echo "Server running at http://localhost:3000"