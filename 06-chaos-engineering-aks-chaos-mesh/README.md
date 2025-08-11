## Project 06 — Chaos Engineering on AKS with Chaos Mesh

Introduce controlled failure to validate reliability and SLOs.

### Prerequisites
- AKS kubeconfig
- Helm 3

### Install Chaos Mesh
```bash
helm repo add chaos-mesh https://charts.chaos-mesh.org
helm repo update
helm upgrade --install chaos-mesh chaos-mesh/chaos-mesh \
  --namespace chaos-testing --create-namespace \
  --set chaosDaemon.runtime=containerd \
  --set chaosDaemon.socketPath=/run/containerd/containerd.sock
```

### Run experiments
- PodKill: randomly kill pods in a namespace
- NetworkChaos: inject latency/packet loss to a service
- StressChaos: CPU and memory stress on a deployment

Example PodKill:
```yaml
apiVersion: chaos-mesh.org/v1alpha1
kind: PodChaos
metadata:
  name: kill-nginx
  namespace: chaos-testing
spec:
  action: pod-kill
  mode: random
  selector:
    namespaces: ["web"]
```
Apply with:
```bash
kubectl apply -f podkill.yaml
```

### Observability
- Correlate with Project 04 dashboards during chaos windows

### Cleanup
```bash
helm uninstall chaos-mesh -n chaos-testing
kubectl delete ns chaos-testing --ignore-not-found
```