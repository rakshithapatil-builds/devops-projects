# Advanced 04 - Monitoring with Prometheus + Grafana

Prometheus collects metrics, Grafana shows them as graphs.

## What I built
- Helm Chart: prometheus-community/kube-prometheus-stack
- Namespace: monitoring (separate from default)
- Grafana: 3/3 Running, port-forward 3000:80, admin login
- Prometheus: Scrapes metrics every 15s via Node Exporter + Kube-State-Metrics
- Nginx Pods: 2/2 Running, visible in Grafana

## Bug I fixed
Pods stuck in ContainerCreating for 7+ mins.
Diagnosed with kubectl describe pod Events: It was Pulling large images (Grafana ~300MB, Prometheus ~200MB), NOT Insufficient memory.
Fix: Wait, don't delete. Images cached after first pull.

## What I learned to check in Grafana (for Job/Interview)
- CPU Usage per Pod: If 90%+ for 5 mins -> Scale replicas 2 -> 4
- Memory Usage per Pod: If keeps going up -> Memory leak / OOMKilled
- Pod Restarts: 0 = healthy, 5+ in 1 hour = CrashLoopBackOff, check logs
- Node CPU/Memory: If node 95% full -> Add node / delete old Pods
- Network = 0: No traffic reaching Pod -> Check Service / Ingress

## Key Queries (PromQL)
# Is Prometheus scraping?
up

# Restarts per container (same as kubectl get pods RESTARTS)
kube_pod_container_status_restarts_total{container="nginx"}

# Restarts for my app only
kube_pod_container_status_restarts_total{namespace="default"}

# CPU usage
rate(container_cpu_usage_seconds_total)

## Commands
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm install monitoring prometheus-community/kube-prometheus-stack --namespace monitoring --create-namespace
kubectl get pods -n monitoring
kubectl get secret -n monitoring monitoring-grafana -o jsonpath="{.data.admin-password}" | base64 --decode; echo
kubectl --namespace monitoring port-forward svc/monitoring-grafana 3000:80
# Open http://localhost:3000

## Interview Line
"In Advanced 04, I installed kube-prometheus-stack with Helm in monitoring namespace. Prometheus scrapes CPU, memory, Pod status via Node Exporter and Kube-State-Metrics every 15s. Grafana connects to Prometheus as data source and shows dashboards. I used Explore with PromQL kube_pod_container_status_restarts_total to check Nginx Pods had 0 restarts, so they are healthy."
