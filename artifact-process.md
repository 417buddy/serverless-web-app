# Artifact Creation and Storage Process

## Overview
This document describes the process for creating and storing artifacts for the serverless web application.

## Frontend Artifacts
- The React application is built using `npm run build`
- Production-ready files are stored in `frontend/build/` directory
- Artifacts include minified JS/CSS, optimized images, and static HTML
- For deployment, these files are uploaded to the S3 static website bucket

## Backend Artifacts
- Lambda functions are packaged as ZIP archives
- Dependencies are bundled with the code
- API Gateway creates deployment artifacts automatically
- SAM CLI handles packaging through the `sam build` command

## Artifact Storage Locations
- Frontend: S3 bucket defined in CloudFormation template (`StaticSiteBucket`)
- Backend: AWS Lambda stores function code in encrypted S3 buckets managed by AWS
- Infrastructure: CloudFormation template stored in version control

## Versioning Strategy
- Git tags for code versioning
- S3 versioning can be enabled for frontend assets (optional)
- CloudFormation manages infrastructure versioning

## Build Artifacts Structure
```
dist/
├── frontend/
│   └── build/          # Production-ready React app
│       ├── static/
│       ├── index.html
│       └── ...
└── backend/
    └── .aws-sam/       # SAM build artifacts
        └── build/
            └── HelloWorldFunction/
                └── app.js
```

## Packaging Script
A packaging script (`package.sh`) consolidates all artifacts:

```bash
#!/bin/bash
# package.sh
BUILD_NUMBER=$1

# Create distribution directory
mkdir -p dist/$BUILD_NUMBER

# Package frontend
cp -r frontend/build dist/$BUILD_NUMBER/frontend

# Package backend
cp -r .aws-sam/build dist/$BUILD_NUMBER/backend

# Package CloudFormation template
cp template.yaml dist/$BUILD_NUMBER/

echo "Artifacts packaged to dist/$BUILD_NUMBER"
```