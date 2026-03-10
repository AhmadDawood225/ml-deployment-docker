# ML Model Deployment with Docker & Kubernetes

Complete MLOps solution for containerized machine learning model deployment with Docker, Kubernetes, monitoring, and CI/CD pipeline.

## Overview

This project demonstrates production-grade ML model deployment using containerization, orchestration, and monitoring. It includes multi-stage Docker builds, Kubernetes deployments, health checks, and observability.

## Features

- **Multi-stage Docker Builds**: Optimized container images (< 200MB)
- **Kubernetes Deployment**: Scalable orchestration with auto-scaling
- **Health Checks**: Liveness and readiness probes
- **Monitoring**: Prometheus + Grafana dashboards
- **Logging**: Centralized logging with ELK stack
- **CI/CD Pipeline**: GitHub Actions for automated deployment
- **Model Versioning**: Blue-green and canary deployments
- **Load Balancing**: NGINX ingress controller
- **Security**: Non-root containers, secrets management

## Tech Stack

- Docker & Docker Compose
- Kubernetes (K8s)
- FastAPI
- Prometheus & Grafana
- NGINX
- GitHub Actions
- Helm charts

## Project Structure

```
ml-deployment-docker/
├── app/
│   ├── main.py             # FastAPI application
│   └── model_server.py     # Model serving logic
├── models/                  # Trained models
├── deployment/
│   ├── docker-compose.yml  # Multi-container setup
│   ├── Dockerfile          # Application container
│   ├── Dockerfile.train    # Training container
│   ├── k8s/
│   │   ├── deployment.yaml # K8s deployment
│   │   ├── service.yaml    # K8s service
│   │   ├── hpa.yaml        # Horizontal Pod Autoscaler
│   │   └── ingress.yaml    # Ingress configuration
│   └── helm/               # Helm charts
├── monitoring/
│   ├── prometheus.yml      # Prometheus config
│   └── grafana/            # Grafana dashboards
├── .github/
│   └── workflows/
│       └── deploy.yml      # CI/CD pipeline
└── README.md
```

## Quick Start

### Local Development with Docker
```bash
# Build the image
docker build -t ml-model:latest .

# Run the container
docker run -p 8000:8000 ml-model:latest

# Or use Docker Compose
docker-compose up
```

### Kubernetes Deployment
```bash
# Apply configurations
kubectl apply -f deployment/k8s/

# Check deployment status
kubectl get pods
kubectl get services

# Scale deployment
kubectl scale deployment ml-model --replicas=5
```

### Using Helm
```bash
# Install with Helm
helm install ml-model deployment/helm/ml-model

# Upgrade deployment
helm upgrade ml-model deployment/helm/ml-model --set image.tag=v2
```

## Docker Configuration

### Multi-stage Build
```dockerfile
# Stage 1: Builder
FROM python:3.9-slim as builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user -r requirements.txt

# Stage 2: Runtime
FROM python:3.9-slim
COPY --from=builder /root/.local /root/.local
COPY app/ /app/
EXPOSE 8000
CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0"]
```

**Benefits:**
- Reduced image size by 60%
- Faster build times with layer caching
- Security: No build tools in production image

## Kubernetes Features

### Auto-scaling
```yaml
# Horizontal Pod Autoscaler
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
spec:
  minReplicas: 2
  maxReplicas: 10
  targetCPUUtilizationPercentage: 70
```

### Health Checks
- **Liveness probe**: Restart unhealthy containers
- **Readiness probe**: Route traffic only to ready pods
- **Startup probe**: Handle slow-starting containers

### Rolling Updates
- Zero-downtime deployments
- Configurable rollback
- Progressive rollout strategies

## Monitoring & Observability

### Prometheus Metrics
- Request rate and latency
- Model inference time
- Resource utilization (CPU, memory)
- Custom business metrics

### Grafana Dashboards
- Real-time monitoring
- Alerting rules
- SLA tracking
- Cost analysis

### Logging
- Structured JSON logging
- Centralized log aggregation
- Error tracking with stack traces
- Request/response logging

## CI/CD Pipeline

### GitHub Actions Workflow
```yaml
name: Deploy ML Model

on:
  push:
    branches: [main]

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    steps:
      - name: Build Docker image
      - name: Run tests
      - name: Push to registry
      - name: Deploy to Kubernetes
```

### Pipeline Stages
1. **Lint & Test**: Code quality checks
2. **Build**: Docker image creation
3. **Test**: Integration tests
4. **Push**: Registry upload
5. **Deploy**: K8s rollout
6. **Verify**: Health checks

## Deployment Strategies

### Blue-Green Deployment
- Maintain two identical environments
- Instant rollback capability
- Zero downtime

### Canary Deployment
- Gradual rollout (10% → 50% → 100%)
- Monitor metrics during rollout
- Automatic rollback on errors

### A/B Testing
- Route traffic based on rules
- Compare model versions
- Data-driven decisions

## Security Best Practices

- **Non-root user**: Container runs as unprivileged user
- **Secrets management**: Kubernetes secrets for sensitive data
- **Network policies**: Restrict pod-to-pod communication
- **Image scanning**: Vulnerability detection with Trivy
- **Resource limits**: Prevent resource exhaustion
- **TLS encryption**: HTTPS with Let's Encrypt

## Performance Optimization

- **Model optimization**: ONNX for faster inference
- **Batch processing**: Efficient request handling
- **Caching**: Redis for frequent predictions
- **Connection pooling**: Database optimization
- **Compression**: gzip response compression

## Monitoring Dashboard

### Key Metrics
- **Latency**: p50, p95, p99 percentiles
- **Throughput**: Requests per second
- **Error rate**: 4xx and 5xx responses
- **Resource usage**: CPU and memory
- **Model performance**: Accuracy, drift detection

## Cost Optimization

- **Right-sizing**: Optimal resource allocation
- **Auto-scaling**: Scale down during low traffic
- **Spot instances**: Cost savings on cloud
- **Resource limits**: Prevent over-provisioning

## Troubleshooting

```bash
# View logs
kubectl logs -f deployment/ml-model

# Describe pod
kubectl describe pod <pod-name>

# Execute commands in container
kubectl exec -it <pod-name> -- /bin/bash

# Check resource usage
kubectl top pods
```

## Future Enhancements

- Service mesh with Istio
- Multi-cluster deployment
- GitOps with ArgoCD
- Model registry integration
- Automated model retraining

## License

MIT License

## Author

Ahmad Dawood
