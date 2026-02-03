# Containerize App with Gordon

## Description
Containerize the Todo Chatbot frontend and backend using Docker AI Agent (Gordon). If Gordon is unavailable, generate standard Docker CLI commands.

## Instructions
1. Check if Gordon is enabled: Run `docker ai "What can you do?"` to verify capabilities.
2. For frontend (e.g., React app in /frontend):
   - Use Gordon: `docker ai "Containerize this React app with Node.js runtime and expose port 3000."`
   - Fallback: Generate Dockerfile with `FROM node:18`, install dependencies, build, and run.
3. For backend (e.g., Node/Express in /backend):
   - Use Gordon: `docker ai "Containerize this Express API with MongoDB connection and expose port 5000."`
   - Fallback: Generate Dockerfile with `FROM node:18`, copy code, install, and CMD to start server.
4. Build and test images locally with Docker Desktop.
5. Output: Generated Dockerfiles, build commands, and image tags (e.g., todo-frontend:latest, todo-backend:latest).

## Supporting Files
- docker-fallback.py: Python script to generate basic Dockerfiles if Gordon fails.

## Invocation
Auto-invoke when user mentions "containerize" or "Dockerize app". Run in subagent for isolation.