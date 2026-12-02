#!/usr/bin/env bash
set -Eeuo pipefail
: "${CLUSTER_NAME: ?Missing cluster name}"
: "${NODE_COUNT:?Missing node count}"
: "${DRIVER: ?Missing driver}"

echo "=============="
echo " MINIKUBE CLUSTER BOOTSTRAP"
echo "========================="
if ! command -v minikube > /dev/null 2>&1; then
  echo "ERROR: Minikube is not installed"
  exit 1
fi
if ! command -v docker >/dev/null 2>&1; then
  echo "ERROR: Docker is not installed"
  exit 1
# Check Docker Engine
if ! docker info >/dev/null 2>&1; then
    echo "ERROR: Docker Engine is not running"
    exit 1
fi

echo "Cluster Name: $CLUSTER_NAME"
echo "Node Count: $NODE_COUNT"
echo "Driver: $DRIVER"

# Start cluster if it is not already running
if minikube status --profile "$CLUSTER_NAME" >/dev/null 2>&1; then

    echo "Cluster already exists and is running."

else

    minikube start \
        --profile "$CLUSTER_NAME" \
        --driver "$DRIVER" \
        --nodes "$NODE_COUNT"

fi

echo "Minikube bootstrap completed."