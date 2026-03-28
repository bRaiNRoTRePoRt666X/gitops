#!/bin/bash
# Sync all applications script

set -e

ENVIRONMENT="${1:-production}"

echo "[deploy] Syncing ${ENVIRONMENT} cluster..."

kubectl apply -k "clusters/${ENVIRONMENT}/apps/infrastructure"
kubectl apply -k "clusters/${ENVIRONMENT}/apps/workloads"
kubectl apply -k "clusters/${ENVIRONMENT}/apps/observability"

echo "[deploy] Sync complete!"
