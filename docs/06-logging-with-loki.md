# 06 — Logging with Loki

Deploy Loki and Promtail to collect cluster logs and visualize them in Grafana.

## 1) Prerequisites
- kind cluster and Helm repos ready
- Grafana available from the monitoring stack (optional but recommended)

## 2) Install Loki stack
```bash
kubectl create namespace logging || true
helm repo add grafana https://grafana.github.io/helm-charts || true
helm repo update
helm upgrade --install loki grafana/loki-stack -n logging \
  --set grafana.enabled=false
```

## 3) Verify components
```bash
kubectl get pods -n logging -o wide
```

## 4) Add Loki datasource in Grafana
- In Grafana → Connections → Data sources → Add data source → Loki
- URL: `http://loki.logging.svc.cluster.local:3100`
- Save & test.

## 5) Query logs
- Explore → `{job="varlogs"}` or `{app_kubernetes_io_name="promtail"}`

## 6) Uninstall
```bash
helm uninstall loki -n logging || true
kubectl delete ns logging || true
```

Next: manage deployments via GitOps — `docs/07-gitops-with-argocd.md`.