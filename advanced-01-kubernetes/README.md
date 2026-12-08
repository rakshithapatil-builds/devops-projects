# Advanced 01 - Kubernetes Nginx Deployment

Deployed Nginx on Minikube (1-node Kubernetes) with Deployment + Service.

## What I built
- Deployment: nginx-deployment, 2 replicas, image nginx:latest
- Service: nginx-service, NodePort 30080
- Self-healing: Deleted a Pod, Kubernetes recreated it automatically
- Scaling: Scaled 2 -> 4 -> 2 with kubectl scale

## Commands
minikube start --driver=docker
kubectl apply -f deployment.yml
kubectl get pods
kubectl get services
minikube service nginx-service --url
curl <url> # Welcome to nginx!
