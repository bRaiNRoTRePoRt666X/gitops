#!/bin/bash
# Cluster validation script

set -e

echo "[validate] Checking cluster connectivity..."
kubectl cluster-info

echo "[validate] Checking namespace status..."
kubectl get namespaces

echo "[validate] Checking pod status..."
kubectl get pods --all-namespaces --field-selector=status.phase!=Running,status.phase!=Succeeded || true

echo "[validate] Checking for pending PVCs..."
kubectl get pvc --all-namespaces --field-selector=status.phase!=Bound || true

echo "[validate] Validation complete!"
