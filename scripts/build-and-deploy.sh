#!/bin/bash

# Build and Deploy Script
# This script builds Docker images and deploys applications to Kubernetes

set -e

APP_NAME=${1:-"simple-web-app"}
IMAGE_TAG=${2:-"latest"}
REGISTRY=${3:-"localhost:5000"}

echo "🏗️  Building and Deploying $APP_NAME"
echo "===================================="

# Check if application directory exists
if [ ! -d "applications/$APP_NAME" ]; then
    echo "❌ Application directory 'applications/$APP_NAME' not found"
    exit 1
fi

cd "applications/$APP_NAME"

# Build Docker image
echo "🐳 Building Docker image..."
docker build -t "$REGISTRY/$APP_NAME:$IMAGE_TAG" .

# Push to registry (if not localhost)
if [ "$REGISTRY" != "localhost:5000" ]; then
    echo "📤 Pushing image to registry..."
    docker push "$REGISTRY/$APP_NAME:$IMAGE_TAG"
fi

# Apply Kubernetes manifests
echo "☸️  Deploying to Kubernetes..."
if [ -f "k8s-manifests.yaml" ]; then
    # Update image in manifests
    sed "s|image: .*/$APP_NAME:.*|image: $REGISTRY/$APP_NAME:$IMAGE_TAG|g" k8s-manifests.yaml | kubectl apply -f -
else
    echo "❌ k8s-manifests.yaml not found in applications/$APP_NAME"
    exit 1
fi

# Wait for deployment
echo "⏳ Waiting for deployment to be ready..."
kubectl wait --for=condition=available --timeout=300s deployment/$APP_NAME

# Get service info
echo "✅ Deployment successful!"
echo ""
echo "Service information:"
kubectl get svc -l app=$APP_NAME

echo ""
echo "Pods:"
kubectl get pods -l app=$APP_NAME

cd - > /dev/null