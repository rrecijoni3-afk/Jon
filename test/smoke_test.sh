#!/usr/bin/env bash
set -e

echo "=========================================="
echo "🧪 Po ekzekutohen Smoke Tests ne Kubernetes..."
echo "=========================================="

NAMESPACE="dev"

# 1. Verifiko nese Pods jane ne gjendje Running
echo "1. Kontrolli i Pod-eve ne namespace '${NAMESPACE}'..."
kubectl get pods -n ${NAMESPACE}

# 2. Testo Liveness Probe direkt te API Pod
API_POD=$(kubectl get pods -n ${NAMESPACE} -l app=api-app -o jsonpath='{.items[0].metadata.name}')

if [ -z "$API_POD" ]; then
  echo "❌ Gabim: Nuk u gjet asnje Pod per api-app!"
  exit 1
fi

echo "2. Testing /healthz te Pod-i: ${API_POD}..."
HTTP_CODE=$(kubectl exec -n ${NAMESPACE} ${API_POD} -- curl -s -o /dev/null -w "%{http_code}" http://localhost:5000/healthz || echo "000")

if [ "$HTTP_CODE" -eq 200 ]; then
  echo "✅ Liveness probe kaloi me sukses (HTTP 200)!"
else
  echo "❌ Liveness probe deshtoi me status code: ${HTTP_CODE}"
  exit 1
fi

echo "=========================================="
echo "🎉 Te gjitha Smoke Tests kaluan me sukses!"
echo "=========================================="
