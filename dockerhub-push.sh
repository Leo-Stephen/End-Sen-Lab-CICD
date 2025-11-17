#!/bin/bash

# Script to push hospital-frontend image to Docker Hub
# Usage: ./dockerhub-push.sh YOUR_DOCKERHUB_USERNAME

if [ -z "$1" ]; then
    echo "❌ Error: Docker Hub username required"
    echo "Usage: ./dockerhub-push.sh YOUR_DOCKERHUB_USERNAME"
    exit 1
fi

DOCKERHUB_USERNAME=$1
IMAGE_NAME="hospital-frontend"
TAG="latest"

echo "🔐 Step 1: Logging in to Docker Hub..."
docker login

echo ""
echo "🏷️  Step 2: Tagging image for Docker Hub..."
docker tag ${IMAGE_NAME}:${TAG} ${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${TAG}

echo ""
echo "📤 Step 3: Pushing image to Docker Hub..."
docker push ${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${TAG}

echo ""
echo "✅ Image pushed successfully!"
echo "📦 Docker Hub Image: ${DOCKERHUB_USERNAME}/${IMAGE_NAME}:${TAG}"
echo ""
echo "🔗 View on Docker Hub: https://hub.docker.com/r/${DOCKERHUB_USERNAME}/${IMAGE_NAME}"

