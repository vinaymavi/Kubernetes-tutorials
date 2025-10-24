# Getting Started with Kubernetes

This guide will help you get started with Kubernetes using the examples in this repository.

## Prerequisites

Before you begin, ensure you have the following installed:

- **Docker**: Container runtime
- **kubectl**: Kubernetes command-line tool
- **minikube** (for local development): Local Kubernetes cluster
- **Git**: Version control

### Installation Instructions

#### macOS (using Homebrew)
```bash
# Install Docker Desktop from https://docker.com/products/docker-desktop

# Install kubectl and minikube
brew install kubectl minikube

# Start Docker Desktop and ensure it's running
```

#### Linux (Ubuntu/Debian)
```bash
# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh

# Install kubectl
curl -LO "https://dl.k8s.io/release/$(curl -L -s https://dl.k8s.io/release/stable.txt)/bin/linux/amd64/kubectl"
sudo install -o root -g root -m 0755 kubectl /usr/local/bin/kubectl

# Install minikube
curl -LO https://storage.googleapis.com/minikube/releases/latest/minikube-linux-amd64
sudo install minikube-linux-amd64 /usr/local/bin/minikube
```

## Quick Start

1. **Clone the repository**
   ```bash
   git clone https://github.com/vinaymavi/Kubernetes-tutorials.git
   cd Kubernetes-tutorials
   ```

2. **Set up local Kubernetes cluster**
   ```bash
   ./scripts/setup-cluster.sh
   ```

3. **Deploy your first application**
   ```bash
   kubectl apply -f manifests/basics/01-pod.yaml
   kubectl get pods
   ```

4. **Check the application**
   ```bash
   kubectl port-forward nginx-pod 8080:80
   # Open http://localhost:8080 in your browser
   ```

## Learning Path

### 1. Kubernetes Basics (Start Here)
- **Pods**: The smallest deployable unit
  ```bash
  kubectl apply -f manifests/basics/01-pod.yaml
  kubectl describe pod nginx-pod
  kubectl logs nginx-pod
  kubectl delete pod nginx-pod
  ```

- **Deployments**: Managing multiple pod replicas
  ```bash
  kubectl apply -f manifests/basics/02-deployment.yaml
  kubectl get deployments
  kubectl scale deployment nginx-deployment --replicas=5
  ```

- **Services**: Exposing applications
  ```bash
  kubectl apply -f manifests/basics/03-service.yaml
  kubectl get services
  ```

### 2. Configuration Management
- **ConfigMaps and Secrets**
  ```bash
  kubectl apply -f manifests/basics/04-configmap-secret.yaml
  kubectl get configmaps
  kubectl get secrets
  ```

### 3. Storage
- **Persistent Volumes**
  ```bash
  kubectl apply -f manifests/storage/01-persistent-volume.yaml
  kubectl get pv,pvc
  ```

- **StatefulSets**
  ```bash
  kubectl apply -f manifests/storage/02-statefulset.yaml
  kubectl get statefulsets
  ```

### 4. Networking
- **Services and Ingress**
  ```bash
  kubectl apply -f manifests/networking/01-ingress.yaml
  kubectl get ingress
  ```

### 5. Security
- **RBAC (Role-Based Access Control)**
  ```bash
  kubectl apply -f manifests/security/01-rbac.yaml
  kubectl get roles,rolebindings
  ```

## Sample Applications

### Simple Web App
Deploy a Node.js web application:

```bash
# Build and deploy
./scripts/build-and-deploy.sh simple-web-app

# Access the application
kubectl port-forward svc/simple-web-app-service 3000:80
```

### API Server
Deploy a REST API server:

```bash
# Build and deploy
./scripts/build-and-deploy.sh api-server

# Test the API
kubectl port-forward svc/api-service 8080:8080
curl http://localhost:8080/api/users
```

## Common Commands

### Pod Management
```bash
# List all pods
kubectl get pods

# Get detailed pod information
kubectl describe pod <pod-name>

# View pod logs
kubectl logs <pod-name>

# Execute commands in a pod
kubectl exec -it <pod-name> -- /bin/bash

# Port forward to access a pod
kubectl port-forward <pod-name> <local-port>:<pod-port>
```

### Deployment Management
```bash
# List deployments
kubectl get deployments

# Scale a deployment
kubectl scale deployment <deployment-name> --replicas=<number>

# Update a deployment
kubectl set image deployment/<deployment-name> <container-name>=<new-image>

# Rollback a deployment
kubectl rollout undo deployment/<deployment-name>
```

### Service Management
```bash
# List services
kubectl get services

# Describe a service
kubectl describe service <service-name>

# Get service endpoints
kubectl get endpoints
```

### Configuration
```bash
# List configmaps
kubectl get configmaps

# List secrets
kubectl get secrets

# View configmap content
kubectl describe configmap <configmap-name>
```

## Troubleshooting

### Common Issues

1. **Pod stuck in Pending state**
   ```bash
   kubectl describe pod <pod-name>
   # Check events for resource constraints or scheduling issues
   ```

2. **Service not accessible**
   ```bash
   kubectl get endpoints <service-name>
   # Ensure pods are running and have correct labels
   ```

3. **Image pull errors**
   ```bash
   kubectl describe pod <pod-name>
   # Check image name and registry access
   ```

### Useful Debugging Commands
```bash
# Get cluster information
kubectl cluster-info

# List all resources
kubectl get all

# Check cluster events
kubectl get events --sort-by=.metadata.creationTimestamp

# Check node status
kubectl get nodes -o wide

# Describe node
kubectl describe node <node-name>
```

## Next Steps

1. Explore the advanced examples in `manifests/advanced/`
2. Try deploying the microservices example
3. Set up monitoring and observability
4. Learn about Helm for package management
5. Explore operators and custom resources

## Resources

- [Official Kubernetes Documentation](https://kubernetes.io/docs/)
- [Kubernetes API Reference](https://kubernetes.io/docs/reference/)
- [kubectl Cheat Sheet](https://kubernetes.io/docs/reference/kubectl/cheatsheet/)
- [Kubernetes Best Practices](https://kubernetes.io/docs/concepts/configuration/overview/)