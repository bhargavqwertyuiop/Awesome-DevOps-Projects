## Project 04 — Observability on AKS (Prometheus, Grafana, Loki)

Install a full observability stack on AKS using Helm. Includes kube-prometheus-stack, Grafana, Loki, and Promtail, plus alert routing.

### Prerequisites
- AKS kubeconfig
- Helm 3, kubectl

### Install kube-prometheus-stack
```bash
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update
helm upgrade --install monitoring prometheus-community/kube-prometheus-stack \
  --namespace monitoring --create-namespace \
  --set grafana.adminPassword='admin1234' \
  --set prometheus.prometheusSpec.retention='7d'
```

### Install Loki + Promtail
```bash
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
helm upgrade --install loki grafana/loki-stack \
  --namespace monitoring \
  --set grafana.enabled=false \
  --set promtail.enabled=true
```

### Access Grafana
```bash
kubectl -n monitoring port-forward svc/monitoring-grafana 3000:80
# open http://localhost:3000 (admin / admin1234)
```

### Dashboards and alerts
- Import Kubernetes cluster and API server dashboards
- Configure Alertmanager receiver to Teams or email via `values.yaml`

### Logs and metrics queries
- Grafana Explore: switch to Loki for logs, Prometheus for metrics

### Cleanup
```bash
helm uninstall monitoring -n monitoring
helm uninstall loki -n monitoring
kubectl delete ns monitoring --ignore-not-found
```