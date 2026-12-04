#!/usr/bin/env bash
# Build the arm64 image, push it to GHCR, and restart the k8s deployment.
# Requires: docker login ghcr.io, and kubectl pointed at the right cluster.
set -euo pipefail

IMAGE=ghcr.io/jothamhernandez/portfolio:latest

cd "$(dirname "$0")/.."

docker build --platform=linux/aarch64 -t "$IMAGE" .
docker push "$IMAGE"
kubectl rollout restart deploy portfolio -n portfolio
