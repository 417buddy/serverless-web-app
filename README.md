# Serverless Web Application

This project demonstrates a complete serverless web application architecture using AWS services. The application consists of a static React frontend hosted on S3 with a Lambda & API Gateway backend.

## Architecture

```
Internet → CloudFront → S3 (Static Site) ←→ API Gateway → Lambda Functions → DynamoDB (optional)
```

### Components

- **Frontend**: React.js application with TypeScript, built and deployed to S3
- **Backend**: AWS Lambda functions exposed through API Gateway
- **Storage**: S3 for static assets, DynamoDB for dynamic data (if needed)
- **Infrastructure**: Defined with AWS SAM (CloudFormation)

## Prerequisites

Before getting started, ensure you have:

- AWS CLI installed and configured (`aws configure`)
- Node.js 18+ and npm
- Docker (for SAM local testing)
- Optional: AWS SAM CLI (for full deployment capabilities)

## Project Structure

```
serverless-web-app/
├── frontend/                 # React.js application
│   ├── public/
│   ├── src/
│   └── package.json
├── backend/
│   └── src/
│       └── hello-world/      # Lambda function code
├── template.yaml            # SAM template defining AWS resources
├── pipeline.sh              # Complete CI/CD pipeline script
├── build-frontend.sh        # Frontend build script
├── build-backend.sh         # Backend build script
├── deploy-frontend.sh       # Frontend deployment script
├── deploy-backend.sh        # Backend deployment script
├── package-artifacts.sh     # Artifact packaging script
├── artifact-process.md      # Documentation for artifact process
├── lambda.test.js           # Backend tests
└── README.md                # This file
```

## Setup Instructions

1. **Clone and navigate to the project:**
   ```bash
   cd serverless-web-app
   ```

2. **Install frontend dependencies:**
   ```bash
   cd frontend
   npm install
   cd ..
   ```

3. **Install AWS SAM CLI** (optional but recommended):
   Follow instructions at https://docs.aws.amazon.com/serverless-application-model/latest/developerguide/install-sam-cli.html

## Development

### Frontend Development

1. Navigate to the frontend directory:
   ```bash
   cd frontend
   ```

2. Run the development server:
   ```bash
   npm start
   ```

3. Visit `http://localhost:3000` to view the application

### Backend Development

1. Test your Lambda function locally (requires SAM CLI):
   ```bash
   sam local invoke HelloWorldFunction --event events/event.json
   ```

2. Test API locally:
   ```bash
   sam local start-api
   ```
   Then visit `http://localhost:3000/hello`

## Build Process

### Manual Build

1. **Build frontend:**
   ```bash
   ./build-frontend.sh
   ```

2. **Build backend** (requires SAM CLI):
   ```bash
   ./build-backend.sh
   ```

### Automated Build

Run the complete pipeline:
```bash
./pipeline.sh
```

## Testing

### Frontend Tests
```bash
cd frontend
npm test
```

### Backend Tests
```bash
# If Jest is available globally
jest

# Or run the simple test with Node
node -e "
const testModule = require('./lambda.test.js');
console.log('Backend test file loaded successfully');
"
```

## Deployment

### Full Deployment

The recommended approach is to run the complete pipeline:
```bash
./pipeline.sh
```

### Step-by-step Deployment

1. **Deploy backend infrastructure** (requires SAM CLI):
   ```bash
   ./deploy-backend.sh
   ```
   Note: On first deployment, use `--guided` flag to configure the deployment

2. **Deploy frontend:**
   ```bash
   ./deploy-frontend.sh
   ```
   Note: This script retrieves the S3 bucket name from the deployed CloudFormation stack

3. **Manual deployment** (if scripts don't work):
   - Find your S3 bucket name from the CloudFormation stack outputs
   - Sync the frontend build directory to S3:
     ```bash
     aws s3 sync ./frontend/build s3://<your-bucket-name> --delete
     ```

## Environment Variables

The frontend application can consume environment variables from the deployment. Common variables include:

- `REACT_APP_API_BASE_URL`: Base URL for the backend API
- `REACT_APP_ENVIRONMENT`: Current environment (dev, staging, prod)

These can be added to the SAM template as stack parameters.

## Security Considerations

- API Gateway should implement proper authentication (Cognito, API Keys, etc.) for production
- S3 bucket policies restrict access appropriately
- Lambda functions follow principle of least privilege with IAM roles
- Secrets should be stored in AWS Systems Manager Parameter Store or Secrets Manager

## Cost Optimization

- S3 hosting costs are minimal for static sites
- Lambda charges based on execution time and memory
- CloudFront caching reduces origin requests
- Enable S3 lifecycle rules for old object cleanup

## Troubleshooting

### Common Issues

1. **Permission Errors**: Ensure AWS credentials have necessary permissions for all services
2. **Cross-origin errors**: Verify API Gateway CORS settings match frontend domain
3. **Build failures**: Check npm packages and dependencies are compatible

2. **Missing SAM CLI**: If SAM is not installed, backend deployment steps will be skipped

### Useful Commands

- List deployed stacks: `aws cloudformation list-stacks --stack-status-filter CREATE_COMPLETE UPDATE_COMPLETE`
- View stack outputs: `aws cloudformation describe-stacks --stack-name serverless-web-app`
- Tail Lambda logs: `sam logs -n HelloWorldFunction -t`

## Cleanup

To remove all deployed resources:

1. Empty and delete the S3 bucket:
   ```bash
   aws s3 rb s3://<your-bucket-name> --force
   ```

2. Delete the CloudFormation stack:
   ```bash
   aws cloudformation delete-stack --stack-name serverless-web-app
   ```

## Roadmap

- Add authentication with AWS Cognito
- Implement CI/CD with GitHub Actions
- Add monitoring with CloudWatch dashboards
- Database integration with DynamoDB
- Custom domain setup with Route 53

---
This project demonstrates a complete serverless web application setup with automated build and deployment processes.