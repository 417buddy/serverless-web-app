#!/bin/bash
set -e

STACK_NAME=\"serverless-web-app\"
TEMPLATE_FILE=\"template.yaml\"

echo \"Deploying SAM application...\"

# Deploy the SAM application
sam deploy \\
    --template-file \"$TEMPLATE_FILE\" \\
    --stack-name \"$STACK_NAME\" \\
    --capabilities CAPABILITY_IAM \\
    --guided

echo \"Deployment completed!\"