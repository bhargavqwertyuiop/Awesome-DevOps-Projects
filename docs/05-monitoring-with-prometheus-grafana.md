# 05 — Monitoring with Prometheus & Grafana

Install the Prometheus Operator stack on your kind cluster.

## 1) Prerequisites
- A running kind cluster (`kind create cluster --name dev`)
- Helm repos added (see `03-kubernetes-kind-and-helm.md`)

## 2) Create namespace
```bash
kubectl create namespace monitoring || true
```

## 3) Install kube-prometheus-stack
```bash
helm upgrade --install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring
```

## 4) Access Grafana
- Port-forward:
  ```bash
kubectl -n monitoring port-forward svc/monitoring-grafana 3000:80
  ```
- Get admin password:
  ```bash
kubectl get secret -n monitoring monitoring-grafana -o jsonpath="{.data.admin-password}" | base64 -d; echo
  ```
- Open: `http://localhost:3000` (user: `admin`)

## 5) Explore dashboards
- Kubernetes/Nodes, Pods, etc.

## 6) Uninstall
```bash
helm uninstall monitoring -n monitoring || true
kubectl delete ns monitoring || true
```

Next: centralize logs — `docs/06-logging-with-loki.md`.