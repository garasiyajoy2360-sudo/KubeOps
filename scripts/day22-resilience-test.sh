#!/bin/bash

set -e

NAMESPACE="demo"
DEPLOYMENT="kubeops"

echo "=================================="
echo " KubeOps Resilience Test"
echo "=================================="

echo ""
echo "1. Checking Kubernetes Deployment"

kubectl get deployment "$DEPLOYMENT" \
-n "$NAMESPACE"

echo ""
echo "2. Checking desired and available replicas"

kubectl get deployment "$DEPLOYMENT" \
-n "$NAMESPACE" \
-o jsonpath='{.status.availableReplicas}'

echo ""

echo ""
echo "3. Checking rollout status"

kubectl rollout status deployment/"$DEPLOYMENT" \
-n "$NAMESPACE" \
--timeout=120s

echo ""
echo "4. Checking application pods"

kubectl get pods -n "$NAMESPACE"

echo ""
echo "5. Checking application health"

kubectl port-forward \
svc/kubeops-api 18080:8080 \
-n "$NAMESPACE" \
>/dev/null 2>&1 &

PF_PID=$!

cleanup() {
    kill "$PF_PID" 2>/dev/null || true
}

trap cleanup EXIT

sleep 5

curl -fsS http://localhost:18080/actuator/health

echo ""
echo ""
echo "6. Checking Kubernetes events"

kubectl get events \
-n "$NAMESPACE" \
--sort-by=.metadata.creationTimestamp

echo ""
echo "=================================="
echo " Resilience Test Completed"
echo "=================================="
