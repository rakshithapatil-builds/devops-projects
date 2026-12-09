# Advanced 05 - Deploy to AWS EKS (Real Kubernetes on AWS)

Minikube = Kubernetes on laptop. EKS = Kubernetes on 【entity-AWS¦canonical_name=AWS】.

## What I built
- EKS Cluster: devops-eks, region ap-south-1 (Mumbai)
- Nodes: 2 x t3.small EC2 instances (managed nodegroup)
- App: nginx-deployment, 2 replicas
- Service: nginx-service, type LoadBalancer
- Public URL: a345d72ced3f54202ae7f261836c5cf6-441419109.ap-south-1.elb.amazonaws.com
- Result: Opened URL in browser, saw "Welcome to nginx!" from AWS, not localhost

## Difference: Minikube vs EKS
- Minikube: kubectl port-forward + localhost:3000, only I can see it
- EKS: LoadBalancer + EXTERNAL-IP (elb.amazonaws.com), anyone in world can open it
- Minikube: Node is my laptop (Docker container)
- EKS: Nodes are real EC2 instances on 【entity-AWS¦canonical_name=AWS】

## Bug I fixed
YAML error: error parsing nginx-deployment.yaml, did not find expected key.
Cause: Folder advanced-05-eks didn't exist, YAML files created in wrong place and got broken.
Fix: mkdir -p folder first, then use kubectl create deployment + kubectl expose instead of YAML files. Same result, no YAML error.

## Commands
eksctl create cluster --name devops-eks --region ap-south-1 --node-type t3.small --nodes 2 --nodes-min 1 --nodes-max 2 --managed
【entity-aws¦canonical_name=AWS】 eks update-kubeconfig --region ap-south-1 --name devops-eks
kubectl get nodes
kubectl create deployment nginx-deployment --image=nginx:latest --replicas=2
kubectl expose deployment nginx-deployment --name=nginx-service --type=LoadBalancer --port=80 --target-port=80
kubectl get svc nginx-service
# Open http://<EXTERNAL-IP> in browser

## Cleanup (to avoid bill)
kubectl delete deployment nginx-deployment
kubectl delete service nginx-service
eksctl delete cluster --name devops-eks --region ap-south-1
# EKS control plane ~$0.10/hour, nodes ~$0.02/hour each. Delete same day.

## Interview Line
"In Advanced 05, I created an EKS cluster in ap-south-1 with eksctl, 2 x t3.small managed nodes. I deployed Nginx with 2 replicas and exposed it as LoadBalancer. AWS created an ELB with EXTERNAL-IP, I opened it in browser and saw Welcome to nginx. Difference from Minikube: Minikube is localhost only, EKS gives a public ELB URL anyone can open. I deleted the cluster same day to avoid cost."
