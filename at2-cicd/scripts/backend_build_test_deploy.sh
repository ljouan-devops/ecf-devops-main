#!/usr/bin/env bash
set -euo pipefail

# Variables attendues :
# - REGISTRY (ex: ghcr.io)
# - IMAGE (ex: ghcr.io/<user>/hello-spring)
# - TAG (ex: latest)
# - KUBECONFIG configuré (aws eks update-kubeconfig)
#
# Exemple:
# export IMAGE=ghcr.io/ljouan-devops/hello-spring
# export TAG=latest

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APP_DIR="$ROOT_DIR/springboot"

: "${IMAGE:?IMAGE is required}"
: "${TAG:=latest}"

echo "[1/4] Build & test (Maven)"
(cd "$APP_DIR" && mvn -q test package)

echo "[2/4] Docker build"
docker build -t "${IMAGE}:${TAG}" "$APP_DIR"

echo "[3/4] Docker push"
docker push "${IMAGE}:${TAG}"

echo "[4/4] Deploy to Kubernetes"
kubectl apply -f "$ROOT_DIR/k8s/backend-deployment.yaml"
kubectl apply -f "$ROOT_DIR/k8s/backend-service.yaml"

echo "Done. Check:"
echo "kubectl get pods"
echo "kubectl get svc hello-spring"
echo "kubectl port-forward svc/hello-spring 8081:80 ثم ouvrir http://localhost:8081/"
