#!/bin/bash
echo "=== CROSS-TENANT ATTACK SIMULATION ==="
echo ""
echo "1. Get Tenant A pod name..."
POD_A=$(kubectl get pods -n tenant-a -l app=rag-app-a -o jsonpath='{.items[0].metadata.name}')
echo "Tenant A Pod: $POD_A"
echo ""
echo "2. Attempt to access Tenant B service from Tenant A pod..."
kubectl exec -n tenant-a $POD_A -- wget -qO- --timeout=5 http://rag-app-b.tenant-b.svc.cluster.local:8000 2>&1 || echo "BLOCKED: Connection refused"
echo ""
echo "3. Verify Tenant A can still access its own service..."
kubectl exec -n tenant-a $POD_A -- wget -qO- --timeout=5 http://rag-app-a.tenant-a.svc.cluster.local:8000 2>&1 || echo "BLOCKED: Connection refused"
echo ""
echo "=== VERIFYING NETWORK POLICIES ==="
kubectl get networkpolicy -n tenant-a
kubectl get networkpolicy -n tenant-b