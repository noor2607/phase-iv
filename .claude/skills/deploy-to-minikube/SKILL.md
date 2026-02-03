# Deploy to Minikube

## Description
Deploy Todo Chatbot Helm charts to local Minikube cluster with AI-assisted operations.

## Instructions
1. Start Minikube: `minikube start`.
2. Install Helm charts: `helm install todo-chart ./helm-charts/`.
3. Use kubectl-ai for scaling/troubleshooting: `kubectl-ai "deploy the todo frontend with 2 replicas"` or `kubectl-ai "check why the pods are failing"`.
4. Monitor with kagent: `kagent "analyze the cluster health"` and `kagent "optimize resource allocation"`.
5. Expose services: `minikube service todo-frontend`.
6. Test: Curl endpoints or open in browser.
7. Output: Deployment status, pod logs, and access URLs.

## Supporting Files
- minikube-setup.sh: Script to initialize Minikube.
- troubleshooting-prompts.txt: Pre-defined prompts for kubectl-ai.

## Invocation
User-invoked only (e.g., /deploy-to-minikube) after charts are ready. Run in subagent for safe execution.