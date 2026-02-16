#!/bin/bash
set -e

echo "Deploying frontend to S3..."

# Get the bucket name from the deployed stack
BUCKET_NAME=$(aws cloudformation describe-stacks --stack-name serverless-web-app --query "Stacks[0].Outputs[?OutputKey=='StaticSiteUrl'].OutputValue" --output text)

if [ -z "$BUCKET_NAME" ]; then
    echo "Error: Could not retrieve bucket name from CloudFormation stack."
    exit 1
fi

echo "Uploading frontend build to S3 bucket: $BUCKET_NAME"

# Sync the build folder to the S3 bucket
aws s3 sync ./frontend/build s3://$BUCKET_NAME --delete

echo "Frontend deployed successfully to: $BUCKET_NAME"