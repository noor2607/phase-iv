# Todo Chatbot Kubernetes Deployment Guide

## Overview
This guide provides instructions for deploying the Todo Chatbot application on a local Kubernetes cluster using Minikube and Helm Charts.

## Prerequisites
- Docker installed and running
- Minikube installed and configured
- kubectl installed and configured
- Helm installed
- kubectl-ai (optional, for AI-assisted operations)
- Kagent (optional, for AI-assisted operations)
- Docker AI Agent (Gordon) access

## Setup Instructions

### 1. Start Minikube Cluster
```bash
minikube start
```

### 2. Containerize Applications with Docker AI Agent (Gordon)
```bash
# Use Docker AI Agent (Gordon) to generate optimized Dockerfiles for frontend and backend
# Then build the images
docker build -t todo-chatbot-frontend:latest -f docker/frontend.Dockerfile .
docker build -t todo-chatbot-backend:latest -f docker/backend.Dockerfile .
```

### 3. Verify Docker Images
```bash
docker images | grep todo-chatbot
```

### 4. Install Helm Charts
```bash
# Install the main todo-chatbot chart
helm install todo-chatbot-release helm-charts/todo-chatbot/ --values helm-charts/todo-chatbot/values.yaml

# Or install backend chart separately if needed
helm install todo-chatbot-backend-release helm-charts/todo-chatbot-backend/ --values helm-charts/todo-chatbot-backend/values.yaml
```

### 5. Verify Installation
```bash
# Check pods status
kubectl get pods

# Check services
kubectl get services

# Check deployments
kubectl get deployments
```

### 6. Access the Application
```bash
# Get frontend service NodePort
kubectl get service todo-chatbot-frontend-service

# Access the application via browser
minikube service todo-chatbot-frontend-service --url
```

## Configuration

### Default Values
- **Frontend**: NodePort service, default replica count: 1
- **Backend**: ClusterIP service, default replica count: 1
- **Resource Limits**: CPU 500m (max 1000m), Memory 512Mi (max 2Gi)
- **Health Checks**: Liveness and readiness probes configured

### Custom Configuration
Values can be customized by modifying the `values.yaml` files in each Helm chart or by passing custom values during installation:

```bash
helm install todo-chatbot-release helm-charts/todo-chatbot/ --values custom-values.yaml
```

## AI-Assisted Operations

### Optimization
Use the optimization script to analyze resource usage and get recommendations:
```bash
./scripts/optimize-deployment.sh
```

### Troubleshooting
Use the troubleshooting script to diagnose deployment issues:
```bash
./scripts/troubleshoot-deployment.sh
```

## Validation
Validate your deployment using:
```bash
./scripts/validate-deployment.sh
```

## Cleanup
To remove the deployment:
```bash
helm uninstall todo-chatbot-release
helm uninstall todo-chatbot-backend-release
```