#!/bin/bash
# ArgoCD Bootstrap Script

set -e

ARGOCD_VERSION="v2.9.0"
NAMESPACE="argocd"

echo "[bootstrap] Installing ArgoCD ${ARGOCD_VERSION}..."

# Create namespace
kubectl create namespace ${NAMESPACE} --dry-run=client -o yaml | kubectl apply -f -

# Install ArgoCD
kubectl apply -n ${NAMESPACE} -f https://raw.githubusercontent.com/argoproj/argo-cd/${ARGOCD_VERSION}/manifests/install.yaml

echo "[bootstrap] Waiting for ArgoCD to be ready..."
kubectl wait --for=condition=Available deployment --all -n ${NAMESPACE} --timeout=300s

# Get initial admin password
echo "[bootstrap] ArgoCD installed successfully!"
echo "[bootstrap] Get admin password:"
echo "  kubectl -n ${NAMESPACE} get secret argocd-initial-admin-secret -o jsonpath='{.data.password}' | base64 -d"
echo "[bootstrap] Port forward:"
echo "  kubectl port-forward svc/argocd-server -n ${NAMESPACE} 8080:443"
