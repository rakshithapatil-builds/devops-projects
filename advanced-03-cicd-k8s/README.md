# Advanced 03 - CI/CD to Kubernetes

Flask app deployed to Minikube via Helm, with GitHub Actions CI.

## Flow
Push to GitHub (main) -> GitHub Actions: pytest -> docker build -> docker push to Docker Hub -> helm upgrade on Minikube

## What I built
- app.py: Flask, returns Hello v1 / v2
- Dockerfile: python:3.11-slim, port 5000
- Helm Chart: my-app, image from Docker Hub, service port 5000
- Workflow: .github/workflows/cicd-k8s.yml

## Commands
helm upgrade my-app-release ./my-app --set image.repository=YOUR_USERNAME/my-cicd-app --set image.tag=latest
kubectl get pods
kubectl port-forward service/my-app-release 8080:5000
curl http://localhost:8080
