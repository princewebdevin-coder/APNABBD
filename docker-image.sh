#!/usr/bin/env bash
set -euo pipefail

# Usage:
#   ./docker-image.sh build
#   ./docker-image.sh tag
#   ./docker-image.sh push
#   ./docker-image.sh pull
#   ./docker-image.sh all

IMAGE_NAME="apnabbd-web"
TAG="latest"
REGISTRY="ghcr.io/your-org"
FULL_IMAGE="$REGISTRY/$IMAGE_NAME:$TAG"

build() {
  echo "Building Docker image: $IMAGE_NAME:$TAG"
  docker build -t "$IMAGE_NAME:$TAG" .
}

tag_image() {
  echo "Tagging image as: $FULL_IMAGE"
  docker tag "$IMAGE_NAME:$TAG" "$FULL_IMAGE"
}

push_image() {
  echo "Pushing image to registry: $FULL_IMAGE"
  docker push "$FULL_IMAGE"
}

pull_image() {
  echo "Pulling image from registry: $FULL_IMAGE"
  docker pull "$FULL_IMAGE"
}

all() {
  build
  tag_image
  push_image
}

case ${1:-} in
  build)
    build
    ;;
  tag)
    tag_image
    ;;
  push)
    push_image
    ;;
  pull)
    pull_image
    ;;
  all)
    all
    ;;
  *)
    cat <<EOF
Usage: $0 <command>
Commands:
  build   - Build the local Docker image
  tag     - Tag the local image for the registry
  push    - Push the tagged image to the registry
  pull    - Pull the image from the registry
  all     - Build + tag + push
EOF
    exit 1
    ;;
esac
