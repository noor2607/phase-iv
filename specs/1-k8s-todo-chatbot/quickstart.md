# Quickstart Guide: Cloud-Native Todo Chatbot Kubernetes Deployment

**Feature**: 1-k8s-todo-chatbot | **Date**: 2026-02-03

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

### 2. Clone or Navigate to Project Directory

```bash
cd /path/to/cloud-native-todo-chatbot
```

### 3. Containerize Applications with Docker AI Agent (Gordon)

#### Frontend Containerization:
```bash
# Use Docker AI Agent (Gordon) to generate optimized Dockerfile for frontend
# (This would be done via AI assistance)
docker build -t todo-chatbot-frontend:latest -f docker/frontend.Dockerfile .
```

#### Backend Containerization:
```bash
# Use Docker AI Agent (Gordon) to generate optimized Dockerfile for backend
# (This would be done via AI assistance)
docker build -t todo-chatbot-backend:latest -f docker/backend.Dockerfile .
```

### 4. Verify Docker Images

```bash
docker images | grep todo-chatbot
```

### 5. Install Helm Charts

```bash
# Navigate to helm charts directory
cd helm-charts

# Install frontend chart
helm install todo-chatbot-frontend todo-chatbot-frontend/ --values todo-chatbot-frontend/values.yaml

# Install backend chart
helm install todo-chatbot-backend todo-chatbot-backend/ --values todo-chatbot-backend/values.yaml
```

### 6. Verify Installation

```bash
# Check pods status
kubectl get pods

# Check services
kubectl get services

# Check deployments
kubectl get deployments
```

### 7. Access the Application

```bash
# Get frontend service NodePort
kubectl get service todo-chatbot-frontend-service

# Access the application via browser
minikube service todo-chatbot-frontend-service --url
```

### 8. Optional: AI-Assisted Optimization

```bash
# Use kubectl-ai to analyze resource usage
kubectl-ai analyze resources

# Use Kagent to troubleshoot deployment issues
kagent diagnose deployment todo-chatbot-frontend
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
helm install todo-chatbot-frontend todo-chatbot-frontend/ --values custom-values.yaml
```

## Troubleshooting

### Common Issues

1. **Images not found**: Ensure Docker images are built and available locally
2. **Minikube not started**: Run `minikube start` before deployment
3. **Insufficient resources**: Check local machine resources against requirements
4. **Service not accessible**: Verify NodePort configuration and firewall settings

### AI-Assisted Diagnostics

Use kubectl-ai or Kagent for automated troubleshooting:

```bash
kubectl-ai explain error <pod-name>
kagent diagnose service todo-chatbot-frontend-service
```

## Cleanup

To remove the deployment:

```bash
helm uninstall todo-chatbot-frontend
helm uninstall todo-chatbot-backend
```