#!/bin/bash

# Load environment variables from .env.local
if [ -f .env.local ]; then
  export $(grep -v '^#' .env.local | xargs)
fi

REGISTRY="${REGISTRY:-127.0.0.1:5000}"
IMAGE_NAME="${IMAGE_NAME:-app-name}"

echo "Building Docker image..."
docker build -t ${IMAGE_NAME}:latest .

echo "Pushing to local registry..."
docker tag ${IMAGE_NAME}:latest ${REGISTRY}/${IMAGE_NAME}:latest

for i in {1..3}; do
  echo "Push attempt $i/3..."
  if docker push ${REGISTRY}/${IMAGE_NAME}:latest; then
    echo "Done! Image pushed to ${REGISTRY}/${IMAGE_NAME}:latest"
    exit 0
  fi
  [ $i -lt 3 ] && sleep 2
done

echo "Push failed after 3 attempts"
exit 1
