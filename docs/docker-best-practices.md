# Docker Best Practices for Kubernetes

This guide covers Docker best practices specifically for applications that will be deployed on Kubernetes.

## Dockerfile Best Practices

### 1. Use Official Base Images
```dockerfile
# Good - Use official, minimal base images
FROM node:18-alpine
FROM python:3.11-slim
FROM golang:1.21-alpine

# Avoid - Large or unofficial images
FROM ubuntu:latest
FROM some-random-image:latest
```

### 2. Use Multi-Stage Builds
```dockerfile
# Build stage
FROM node:18-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production

# Production stage
FROM node:18-alpine AS production
WORKDIR /app
COPY --from=builder /app/node_modules ./node_modules
COPY . .
USER node
EXPOSE 3000
CMD ["npm", "start"]
```

### 3. Create Non-Root Users
```dockerfile
# Create a non-root user
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001

# Change ownership
RUN chown -R nodejs:nodejs /app
USER nodejs
```

### 4. Use .dockerignore
Create a `.dockerignore` file to exclude unnecessary files:
```
node_modules
npm-debug.log
Dockerfile
.dockerignore
.git
.gitignore
README.md
.env
.nyc_output
coverage
.cache
```

### 5. Optimize Layer Caching
```dockerfile
# Good - Dependencies first (they change less frequently)
COPY package*.json ./
RUN npm ci --only=production
COPY . .

# Bad - Everything copied together
COPY . .
RUN npm ci --only=production
```

### 6. Use Specific Image Tags
```dockerfile
# Good - Specific version
FROM node:18.17.1-alpine

# Bad - Latest tag
FROM node:latest
```

## Security Best Practices

### 1. Scan Images for Vulnerabilities
```bash
# Using Trivy
trivy image your-image:tag

# Using Docker Scout
docker scout cves your-image:tag
```

### 2. Keep Images Up to Date
```bash
# Regularly update base images
docker pull node:18-alpine
docker build -t your-app:latest .
```

### 3. Use Distroless Images When Possible
```dockerfile
# For Go applications
FROM gcr.io/distroless/static:nonroot
COPY --from=builder /app/main /
USER nonroot:nonroot
ENTRYPOINT ["/main"]
```

## Image Size Optimization

### 1. Choose Minimal Base Images
```dockerfile
# Alpine variants are smaller
FROM node:18-alpine    # ~110MB
# vs
FROM node:18           # ~900MB
```

### 2. Remove Package Managers After Use
```dockerfile
RUN apk add --no-cache build-base && \
    npm install && \
    apk del build-base
```

### 3. Use Multi-Stage Builds
```dockerfile
FROM golang:1.21-alpine AS builder
WORKDIR /app
COPY . .
RUN go build -o main .

FROM alpine:latest
RUN apk --no-cache add ca-certificates
COPY --from=builder /app/main /main
CMD ["/main"]
```

## Health Checks

### 1. Add Health Check Instructions
```dockerfile
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost:3000/health || exit 1
```

### 2. Create Health Check Endpoints
```javascript
// Node.js example
app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'healthy',
    timestamp: new Date().toISOString()
  });
});
```

## Configuration Management

### 1. Use Environment Variables
```dockerfile
ENV NODE_ENV=production
ENV PORT=3000
```

### 2. Avoid Hardcoded Values
```dockerfile
# Good
EXPOSE ${PORT}
CMD ["sh", "-c", "npm start"]

# Bad
EXPOSE 3000
CMD ["npm", "start"]
```

## Kubernetes-Specific Considerations

### 1. Use Labels
```dockerfile
LABEL app="my-app" \
      version="1.0.0" \
      maintainer="your-email@example.com"
```

### 2. Set Working Directory
```dockerfile
WORKDIR /app
```

### 3. Handle Signals Properly
```dockerfile
# Use exec form to ensure proper signal handling
CMD ["npm", "start"]
# Not: CMD npm start
```

## Example Production Dockerfile

```dockerfile
# Node.js Production Dockerfile
FROM node:18-alpine AS builder

WORKDIR /app

# Copy package files
COPY package*.json ./

# Install dependencies
RUN npm ci --only=production && npm cache clean --force

# Production stage
FROM node:18-alpine AS production

# Install security updates
RUN apk --no-cache upgrade

# Create app directory
WORKDIR /app

# Create non-root user
RUN addgroup -g 1001 -S nodejs && \
    adduser -S nodejs -u 1001

# Copy dependencies
COPY --from=builder --chown=nodejs:nodejs /app/node_modules ./node_modules

# Copy application code
COPY --chown=nodejs:nodejs . .

# Switch to non-root user
USER nodejs

# Expose port
EXPOSE 3000

# Add health check
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget --no-verbose --tries=1 --spider http://localhost:3000/health || exit 1

# Start application
CMD ["node", "server.js"]
```

## Building and Testing

### 1. Build Process
```bash
# Build image
docker build -t my-app:v1.0.0 .

# Test locally
docker run -p 3000:3000 my-app:v1.0.0

# Scan for vulnerabilities
trivy image my-app:v1.0.0
```

### 2. Tag and Push
```bash
# Tag for registry
docker tag my-app:v1.0.0 registry.example.com/my-app:v1.0.0

# Push to registry
docker push registry.example.com/my-app:v1.0.0
```

## CI/CD Integration

### GitHub Actions Example
```yaml
- name: Build and push Docker image
  uses: docker/build-push-action@v4
  with:
    context: .
    platforms: linux/amd64,linux/arm64
    push: true
    tags: |
      ${{ env.REGISTRY }}/${{ env.IMAGE_NAME }}:latest
      ${{ env.REGISTRY }}/${{ env.IMAGE_NAME }}:${{ github.sha }}
```

## Monitoring and Logging

### 1. Structured Logging
```javascript
// Use structured JSON logging
console.log(JSON.stringify({
  level: 'info',
  message: 'Server started',
  port: 3000,
  timestamp: new Date().toISOString()
}));
```

### 2. Expose Metrics
```dockerfile
# Expose metrics port if using Prometheus
EXPOSE 9090
```

## Common Mistakes to Avoid

1. **Running as root user**
2. **Using latest tags in production**
3. **Not using .dockerignore**
4. **Installing unnecessary packages**
5. **Not optimizing layer caching**
6. **Hardcoding configuration values**
7. **Not scanning for vulnerabilities**
8. **Large image sizes**
9. **Poor signal handling**
10. **No health checks**

## Tools and Resources

- [Docker Best Practices](https://docs.docker.com/develop/dev-best-practices/)
- [Hadolint](https://github.com/hadolint/hadolint) - Dockerfile linter
- [Dive](https://github.com/wagoodman/dive) - Image layer analyzer
- [Trivy](https://github.com/aquasecurity/trivy) - Vulnerability scanner
- [Docker Scout](https://docs.docker.com/scout/) - Security insights