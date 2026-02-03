#!/bin/bash

# AI-assisted troubleshooting script
# This script uses Kagent to diagnose potential deployment issues

echo "Starting AI-assisted troubleshooting..."

# Check if kagent is installed
if ! command -v kagent &> /dev/null; then
    echo "kagent is not installed. Please install it first."
    exit 1
fi

# Diagnose deployment issues
echo "Diagnosing deployment issues..."
kagent diagnose deployment

# Check for common problems
echo "Checking for common deployment issues..."
kubectl get pods
kubectl get services
kubectl get deployments

echo "AI-assisted troubleshooting complete."