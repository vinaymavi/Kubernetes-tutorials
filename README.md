# Kubernetes Tutorials

This repository contains comprehensive Kubernetes tutorials with practical examples, YAML manifests, sample applications, and CI/CD workflows.

## Repository Structure

```
├── manifests/              # Kubernetes YAML manifests
│   ├── basics/             # Basic K8s resources (pods, services, deployments)
│   ├── storage/            # Persistent volumes, storage classes
│   ├── networking/         # Ingress, network policies
│   ├── security/           # RBAC, security contexts, policies
│   ├── monitoring/         # Monitoring and observability
│   └── advanced/           # Advanced topics (operators, CRDs)
├── applications/           # Sample applications for Docker images
│   ├── simple-web-app/     # Basic web application
│   ├── api-server/         # REST API server
│   └── microservices/      # Microservices examples
├── .github/workflows/      # GitHub Actions for CI/CD
├── docs/                   # Tutorial documentation
└── scripts/                # Utility scripts
```

## Getting Started

### Prerequisites
- Docker installed
- Kubernetes cluster (minikube, kind, or cloud provider)
- kubectl configured
- Basic understanding of containers

### Quick Start
1. Clone this repository
2. Navigate to specific tutorial folders
3. Follow the README in each section
4. Apply manifests using `kubectl apply -f <file>`

## Tutorials Overview

### 1. Kubernetes Basics
- Pods, ReplicaSets, Deployments
- Services and Service Discovery
- ConfigMaps and Secrets

### 2. Storage
- Persistent Volumes and Claims
- Storage Classes
- StatefulSets

### 3. Networking
- Ingress Controllers
- Network Policies
- Service Mesh basics

### 4. Security
- RBAC (Role-Based Access Control)
- Security Contexts
- Pod Security Standards

### 5. Monitoring & Observability
- Metrics and Logging
- Health Checks
- Monitoring Stack

### 6. Advanced Topics
- Custom Resource Definitions (CRDs)
- Operators
- GitOps

## Sample Applications

Each application in the `applications/` directory includes:
- Source code
- Dockerfile
- Kubernetes manifests
- GitHub Actions workflow for automated builds

## CI/CD with GitHub Actions

The repository includes GitHub Actions workflows that:
- Build Docker images
- Push to container registry
- Deploy to Kubernetes (optional)
- Run security scans

## Contributing

1. Fork the repository
2. Create a feature branch
3. Add your tutorial or improvement
4. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.