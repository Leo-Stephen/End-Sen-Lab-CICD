#!/bin/bash

# Script to demonstrate the deployed frontend

echo "╔═══════════════════════════════════════════════════════════╗"
echo "║   Hospital Frontend - Kubernetes Deployment Demo          ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""

echo "📋 STEP 1: Checking Deployment Status"
echo "────────────────────────────────────────"
kubectl get all -l app=hospital-frontend
echo ""

echo "🐳 STEP 2: Docker Image Information"
echo "────────────────────────────────────────"
docker images | grep hospital-frontend
echo ""

echo "🌐 STEP 3: Service Access Information"
echo "────────────────────────────────────────"
echo "Service Type: NodePort"
echo "NodePort: 30080"
echo "Cluster IP: $(kubectl get svc hospital-frontend-service -o jsonpath='{.spec.clusterIP}')"
echo ""

echo "📡 STEP 4: Starting Port Forward (Access at http://localhost:8080)"
echo "────────────────────────────────────────"
echo "Starting port-forward in background..."
kubectl port-forward svc/hospital-frontend-service 8080:80 > /dev/null 2>&1 &
PF_PID=$!
sleep 2

if kill -0 $PF_PID 2>/dev/null; then
    echo "✅ Port-forward started successfully (PID: $PF_PID)"
    echo ""
    echo "🌍 Access the frontend at:"
    echo "   → http://localhost:8080"
    echo ""
    echo "📊 Testing endpoint..."
    HTTP_CODE=$(curl -s -o /dev/null -w "%{http_code}" http://localhost:8080)
    if [ "$HTTP_CODE" = "200" ]; then
        echo "✅ Frontend is responding (HTTP $HTTP_CODE)"
        echo ""
        echo "💡 To stop port-forward: kill $PF_PID"
    else
        echo "⚠️  Frontend responded with HTTP $HTTP_CODE"
    fi
else
    echo "❌ Failed to start port-forward"
fi

echo ""
echo "📦 Docker Hub Information:"
echo "────────────────────────────────────────"
echo "Local image: hospital-frontend:latest"
echo "To push to Docker Hub, run:"
echo "  1. docker login"
echo "  2. docker tag hospital-frontend:latest YOUR_USERNAME/hospital-frontend:latest"
echo "  3. docker push YOUR_USERNAME/hospital-frontend:latest"
echo ""
echo "Or use the provided script:"
echo "  ./dockerhub-push.sh YOUR_USERNAME"

