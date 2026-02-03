# Generate Helm Charts

## Description
Create Helm charts for Todo Chatbot deployment using kubectl-ai and kagent.

## Instructions
1. Use kubectl-ai to generate initial manifests: `kubectl-ai "Create a Helm chart template for a frontend deployment with 2 replicas and a service on port 3000."`
2. For backend: `kubectl-ai "Generate Helm chart for backend with MongoDB statefulset, 1 replica, and persistent volume."`
3. Combine into a Helm chart structure: Chart.yaml, values.yaml, templates/deployment.yaml, etc.
4. Optimize with kagent: `kagent "optimize resource allocation for this Helm chart based on local Minikube cluster."`
5. Validate: `helm lint` and dry-run install.
6. Output: Full Helm chart directory ready for deployment.

## Supporting Files
- helm-template.yaml: Base YAML for overrides.
- kagent-config.json: Config for resource optimization.

## Invocation
Auto-invoke on "create Helm charts" or "package for Kubernetes". Use plan mode first to outline chart structure.