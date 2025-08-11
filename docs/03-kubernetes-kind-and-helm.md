# 03 — Kubernetes with kind and Helm

Deploy a containerized app to a local Kubernetes cluster using kind and Helm.

## 1) Create a kind cluster
```bash
kind create cluster --name dev
kubectl cluster-info --context kind-dev
kubectl get nodes
```

## 2) Add Helm repos
```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
```

## 3) Create a namespace
```bash
kubectl create namespace demo
```

## 4) Deploy a demo NGINX via Helm
```bash
helm upgrade --install web bitnami/nginx --namespace demo \
  --set service.type=NodePort \
  --set service.nodePorts.http=30080
```

## 5) Access the service
- Find a node IP:
  ```bash
kubectl get nodes -o wide
  ```
- Open: `http://<node-ip>:30080`

## 6) Roll out an update (Helm values)
```bash
helm upgrade --install web bitnami/nginx --namespace demo \
  --set serverBlock="return 200 'Hello from Helm!';"
```

## 7) Clean up
```bash
helm uninstall web -n demo || true
kubectl delete ns demo || true
kind delete cluster --name dev || true
```

Next: provision infra with Terraform — `docs/04-terraform-with-localstack.md`.