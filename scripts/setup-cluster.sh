#!/bin/bash

# Kubernetes Cluster Setup Script
# This script helps set up a local Kubernetes cluster using minikube

set -e

echo "🚀 Kubernetes Cluster Setup Script"
echo "=================================="

# Check if minikube is installed
if ! command -v minikube &> /dev/null; then
    echo "❌ minikube is not installed. Please install minikube first."
    echo "   macOS: brew install minikube"
    echo "   Linux: https://minikube.sigs.k8s.io/docs/start/"
    exit 1
fi

# Check if kubectl is installed
if ! command -v kubectl &> /dev/null; then
    echo "❌ kubectl is not installed. Please install kubectl first."
    echo "   macOS: brew install kubectl"
    echo "   Linux: https://kubernetes.io/docs/tasks/tools/"
    exit 1
fi

# Start minikube
echo "🔧 Starting minikube cluster..."
minikube start --driver=docker --cpus=2 --memory=4096

# Enable addons
echo "🔧 Enabling useful addons..."
minikube addons enable ingress
minikube addons enable metrics-server
minikube addons enable dashboard

# Verify cluster
echo "✅ Verifying cluster..."
kubectl cluster-info
kubectl get nodes

echo ""
echo "🎉 Kubernetes cluster is ready!"
echo ""
echo "Useful commands:"
echo "  kubectl get pods --all-namespaces"
echo "  minikube dashboard"
echo "  minikube ip"
echo ""
echo "To stop the cluster: minikube stop"
echo "To delete the cluster: minikube delete"