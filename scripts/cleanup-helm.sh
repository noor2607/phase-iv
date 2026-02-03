#!/bin/bash

# Cleanup/uninstall script for Helm charts

echo "Uninstalling Todo Chatbot Helm releases..."

# Uninstall the main todo-chatbot release
helm uninstall todo-chatbot-release 2>/dev/null || echo "todo-chatbot-release not found or already uninstalled"

# Uninstall the backend release if it exists
helm uninstall todo-chatbot-backend-release 2>/dev/null || echo "todo-chatbot-backend-release not found or already uninstalled"

echo "Helm releases uninstalled successfully."