# Cloud-Native Todo Chatbot - Kubernetes Deployment

This project consists of a Next.js frontend deployed on Vercel and a FastAPI backend deployed on Hugging Face Spaces, with local Kubernetes deployment capabilities using Minikube and Helm Charts.

## Project Structure

- `frontend/` - Next.js frontend application
- `backend_todo_chatbot/` - FastAPI backend application for AI chat functionality
- `docker/` - Dockerfiles for containerization
- `helm-charts/` - Helm charts for deployment
- `k8s-manifests/` - Raw Kubernetes manifests
- `scripts/` - Utility and AI-assisted operation scripts
- `docs/` - Documentation for deployment and operations

## Overview

This is a full-stack todo application with AI chatbot functionality, enhanced with cloud-native deployment capabilities. The project uses a dual-backend approach:
- Main backend for authentication and task management
- Separate AI chatbot backend for natural language processing
- Kubernetes deployment with AI-assisted DevOps workflows

## Configuration

### Frontend (Deployed at https://todo-phase-iii.vercel.app/)

The frontend is configured to connect to two different backends using separate environment variables:

1. **Main Backend** (Authentication & Task Management):
   - Uses `NEXT_PUBLIC_API_BASE_URL` environment variable
   - Handles user authentication, registration, login, and task CRUD operations

2. **Chatbot Backend** (AI Chat Functionality):
   - Uses `NEXT_PUBLIC_BACKEND_URL` environment variable
   - Currently set to: `https://larebnoor-todo-chatbot.hf.space/`
   - Handles AI chat functionality and natural language processing

### Backend (Deployed at https://larebnoor-todo-chatbot.hf.space)

The chatbot backend is configured with CORS to allow requests from:
- `https://todo-phase-iii.vercel.app` (production frontend)
- `http://localhost:3000` (local development)
- `http://localhost:3001` (alternative local port)
- `http://localhost:8000` (backend local server)

## Files Using Each Backend

### Main Backend (`NEXT_PUBLIC_API_BASE_URL`)
- `frontend/app/signin/page.tsx` - Login functionality
- `frontend/app/signup/page.tsx` - Registration functionality
- `frontend/lib/api.ts` - Base API client (default for most requests)
- `frontend/services/taskService.ts` - Task management operations

### Chatbot Backend (`NEXT_PUBLIC_BACKEND_URL`)
- `frontend/components/ChatInterface.tsx` - AI chat functionality

## Environment Variables

### Frontend
- `NEXT_PUBLIC_API_BASE_URL`: Points to the main backend API
- `NEXT_PUBLIC_BACKEND_URL`: Points to the chatbot backend API (currently https://larebnoor-todo-chatbot.hf.space/)

### Backend
- `COHERE_API_KEY`: API key for Cohere integration
- `JWT_SECRET`: Secret for JWT token generation
- `DATABASE_URL`: Database connection string

## Cloud-Native Deployment

### Kubernetes Deployment with Minikube and Helm

This project includes infrastructure-as-code for local Kubernetes deployment:

#### Prerequisites
- Docker installed and running
- Minikube installed and configured
- kubectl installed and configured
- Helm installed
- kubectl-ai (optional, for AI-assisted operations)
- Kagent (optional, for AI-assisted operations)

#### Deployment Steps
1. **Start Minikube**: `minikube start`
2. **Build Images**: Build Docker images for frontend and backend
3. **Deploy**: Use Helm to install the charts from `helm-charts/` directory
4. **Access**: Use `minikube service` to access the frontend

#### AI-Assisted DevOps Workflows
- **Containerization**: Docker AI Agent (Gordon) generates optimized Dockerfiles
- **Resource Optimization**: kubectl-ai analyzes and recommends resource usage improvements
- **Troubleshooting**: Kagent diagnoses deployment issues and suggests fixes

### Backend Deployment to Hugging Face Spaces
The backend can be deployed to Hugging Face Spaces using the provided Dockerfile.

### Frontend Deployment to Vercel
The frontend can be deployed to Vercel with both environment variables properly configured.

For detailed Kubernetes deployment instructions, see the [Deployment Guide](docs/deployment-guide.md).