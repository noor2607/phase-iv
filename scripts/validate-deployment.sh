#!/bin/bash

# Deployment validation script
# Validates that the Todo Chatbot deployment is working correctly

echo "Validating Todo Chatbot deployment..."

# Check if deployments are ready
echo "Checking deployments..."
kubectl get deployments

# Check if pods are running
echo "Checking pods..."
kubectl get pods

# Check if services are available
echo "Checking services..."
kubectl get services

# Validate that the expected number of pods are running
FRONTEND_PODS=$(kubectl get pods -l app=todo-chatbot-frontend --no-headers | wc -l)
BACKEND_PODS=$(kubectl get pods -l app=todo-chatbot-backend --no-headers | wc -l)

echo "Frontend pods running: $FRONTEND_PODS"
echo "Backend pods running: $BACKEND_PODS"

# Check if pods are in Running state
FRONTEND_RUNNING=$(kubectl get pods -l app=todo-chatbot-frontend --no-headers | grep -c "Running")
BACKEND_RUNNING=$(kubectl get pods -l app=todo-chatbot-backend --no-headers | grep -c "Running")

if [ "$FRONTEND_PODS" -eq "$FRONTEND_RUNNING" ] && [ "$BACKEND_PODS" -eq "$BACKEND_RUNNING" ]; then
    echo "✓ All pods are running"
else
    echo "✗ Some pods are not running"
    exit 1
fi

# Check if services are accessible
FRONTEND_SERVICE=$(kubectl get service todo-chatbot-frontend-service --no-headers --output custom-columns=":spec.type" 2>/dev/null)
BACKEND_SERVICE=$(kubectl get service todo-chatbot-backend-service --no-headers --output custom-columns=":spec.type" 2>/dev/null)

if [ -n "$FRONTEND_SERVICE" ] && [ -n "$BACKEND_SERVICE" ]; then
    echo "✓ Services are available"
else
    echo "✗ Services are not available"
    exit 1
fi

echo "✓ Deployment validation successful!"