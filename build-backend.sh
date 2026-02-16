#!/bin/bash
set -e

echo "Validating SAM template..."

# Validate the SAM template
sam validate

echo "Building SAM application..."
sam build

echo "SAM build completed successfully!"