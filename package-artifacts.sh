#!/bin/bash
set -e

VERSION=${1:-$(date +%Y%m%d-%H%M%S)}

echo "Packaging artifacts with version: $VERSION"

# Create distribution directory
DIST_DIR="dist/$VERSION"
mkdir -p "$DIST_DIR/frontend" "$DIST_DIR/backend"

# Copy frontend build
if [ -d "frontend/build" ]; then
    cp -r frontend/build "$DIST_DIR/frontend/"
else
    echo "Error: Frontend build directory does not exist. Run build-frontend.sh first."
    exit 1
fi

# Copy backend build (if SAM build has been run)
if [ -d ".aws-sam/build" ]; then
    cp -r .aws-sam/build "$DIST_DIR/backend/"
else
    echo "Warning: Backend build directory does not exist. Run build-backend.sh first."
fi

# Copy SAM template
cp template.yaml "$DIST_DIR/"

# Create a manifest file
cat > "$DIST_DIR/MANIFEST" << EOF
Artifact Version: $VERSION
Build Timestamp: $(date -u)
Git Commit: $(git rev-parse HEAD 2>/dev/null || echo "unknown")
Frontend Built: $(if [ -d "frontend/build" ]; then echo "yes"; else echo "no"; fi)
Backend Built: $(if [ -d ".aws-sam/build" ]; then echo "yes"; else echo "no"; fi)
EOF

echo "Artifacts packaged to: $DIST_DIR"
echo "Package contents:"
find "$DIST_DIR" -type f | sort