# Advanced 03 - CI/CD to Kubernetes

Flask app deployed to Minikube via Helm, with 【entity-GitHub¦canonical_name=GitHub】 Actions CI.

## Flow
Push to 【entity-GitHub¦canonical_name=GitHub】 (main) -> 【entity-GitHub¦canonical_name=GitHub】 Actions: pytest -> docker build -> docker push to Docker Hub -> helm upgrade on Minikube

## What I built
- app.py: Flask, returns Hello v1 / v2
- Dockerfile: python:3.11-slim, port 5000
- Helm Chart: my-app, image from Docker Hub, service port 5000
- Workflow: .【entity-github¦canonical_name=GitHub】/workflows/cicd-k8s.yml

## Bug I fixed
Build passed, push failed: "access token has insufficient scopes"
Fix: Docker Hub token was Read-Only. Recreated with Read, Write, Delete, updated DOCKERHUB_TOKEN secret, re-ran job.

## Commands
helm upgrade my-app-release ./my-app --set image.repository=YOUR_USERNAME/my-cicd-app --set image.tag=latest
kubectl get pods
kubectl port-forward service/my-app-release 8080:5000
curl http://localhost:8080
