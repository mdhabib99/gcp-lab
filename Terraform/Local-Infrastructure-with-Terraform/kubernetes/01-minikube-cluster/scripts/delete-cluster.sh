#!/usr/bin/env bash


set -Eeuo pipefail

: "${CLUSTER_NAME:?Missing cluster name}"

echo "Deleting Minikube profile: $CLUSTER_NAME"

minikube delete --profile "$CLUSTER_NAME"

echo "Minikube cluster deleted."