# Data Model: Cloud-Native Todo Chatbot Kubernetes Deployment

**Feature**: 1-k8s-todo-chatbot | **Date**: 2026-02-03

## Kubernetes Resource Models

### Deployment Configuration
- **Name**: Unique identifier for the deployment
- **Namespace**: Kubernetes namespace for resource isolation
- **Replicas**: Number of pod instances (default: 1)
- **Container Image**: Docker image reference with tag
- **Resources**: CPU and memory requests/limits
  - CPU Request: Minimum CPU allocation
  - CPU Limit: Maximum CPU allocation (max 1000m)
  - Memory Request: Minimum memory allocation
  - Memory Limit: Maximum memory allocation (max 2Gi)
- **Environment Variables**: Configuration parameters
- **Health Checks**: Liveness and readiness probe definitions
- **Labels**: Metadata for resource identification and selection

### Service Configuration
- **Name**: Unique identifier for the service
- **Type**: Service type (ClusterIP, NodePort, etc.)
- **Ports**: Port mappings (containerPort, servicePort)
- **Selector**: Label selector to identify target pods
- **NodePort**: Specific node port assignment (for NodePort services)

### Helm Chart Configuration
- **Chart Name**: Name of the Helm chart
- **Version**: Semantic version of the chart
- **Description**: Brief description of the chart
- **AppVersion**: Version of the application being deployed
- **Parameters**: Configurable values (image, replicas, resources, etc.)
- **Dependencies**: Chart dependencies (if any)

### Container Configuration
- **Image**: Docker image reference
- **Image Pull Policy**: When to pull the image (Always, IfNotPresent, Never)
- **Command**: Override entrypoint command (optional)
- **Args**: Override command arguments (optional)
- **Volume Mounts**: Mount points for persistent storage
- **Security Context**: Security settings for the container

## Configuration Parameters

### Frontend Service Parameters
- **frontend.image.repository**: Docker image repository for frontend
- **frontend.image.tag**: Docker image tag for frontend
- **frontend.replicaCount**: Number of frontend replicas
- **frontend.service.type**: Service type for frontend (NodePort)
- **frontend.service.port**: Service port for frontend
- **frontend.resources.limits.cpu**: CPU limit for frontend
- **frontend.resources.limits.memory**: Memory limit for frontend
- **frontend.resources.requests.cpu**: CPU request for frontend
- **frontend.resources.requests.memory**: Memory request for frontend
- **frontend.nodeSelector**: Node selection constraints
- **frontend.affinity**: Pod affinity/anti-affinity rules

### Backend Service Parameters
- **backend.image.repository**: Docker image repository for backend
- **backend.image.tag**: Docker image tag for backend
- **backend.replicaCount**: Number of backend replicas
- **backend.service.type**: Service type for backend (ClusterIP)
- **backend.service.port**: Service port for backend
- **backend.resources.limits.cpu**: CPU limit for backend
- **backend.resources.limits.memory**: Memory limit for backend
- **backend.resources.requests.cpu**: CPU request for backend
- **backend.resources.requests.memory**: Memory request for backend
- **backend.env**: Environment variables for backend
- **backend.nodeSelector**: Node selection constraints
- **backend.affinity**: Pod affinity/anti-affinity rules

## Health Check Specifications

### Liveness Probe
- **Initial Delay**: Time before first probe (default: 30s)
- **Period**: Interval between probes (default: 10s)
- **Timeout**: Timeout for probe (default: 5s)
- **Failure Threshold**: Consecutive failures before restart (default: 3)
- **Success Threshold**: Consecutive successes to be healthy (default: 1)

### Readiness Probe
- **Initial Delay**: Time before first probe (default: 5s)
- **Period**: Interval between probes (default: 5s)
- **Timeout**: Timeout for probe (default: 3s)
- **Failure Threshold**: Consecutive failures before unready (default: 3)
- **Success Threshold**: Consecutive successes to be ready (default: 1)

## Resource Constraints

### CPU Limits
- Default request: 100m
- Default limit: 500m
- Maximum limit: 1000m (1 CPU core)

### Memory Limits
- Default request: 128Mi
- Default limit: 512Mi
- Maximum limit: 2Gi

### Storage Constraints
- Ephemeral storage only for local development
- No persistent volumes required for basic deployment