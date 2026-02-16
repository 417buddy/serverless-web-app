#!/bin/bash
set -e

echo "Building frontend application..."

cd frontend

# Install dependencies
npm install

# Build the production-ready app
npm run build

echo "Frontend build completed successfully!"