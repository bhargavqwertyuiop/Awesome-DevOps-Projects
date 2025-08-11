## Project 08 — Azure Container Apps with Dapr

Deploy microservices to Azure Container Apps (ACA) and use Dapr for service invocation, pub/sub, and state management.

### Prerequisites
- Azure CLI `containerapp` extension
```bash
az extension add --name containerapp --upgrade
az provider register --namespace Microsoft.App
```

### Environment and Log Analytics
```bash
az group create -n rg-aca -l eastus
az monitor log-analytics workspace create -g rg-aca -n law-aca
az monitor app-insights component create -g rg-aca -l eastus -a appi-aca --workspace law-aca
az containerapp env create -g rg-aca -n aca-env -l eastus --logs-workspace-id $(az monitor log-analytics workspace show -g rg-aca -n law-aca --query customerId -o tsv) --logs-workspace-key $(az monitor log-analytics workspace get-shared-keys -g rg-aca -n law-aca --query primarySharedKey -o tsv)
```

### Deploy apps with Dapr sidecars
```bash
az containerapp up -g rg-aca -n svc-orders -e aca-env \
  --image mcr.microsoft.com/azuredocs/containerapps-helloworld:latest \
  --ingress external --target-port 80 \
  --dapr-enabled true --dapr-app-id orders --dapr-app-port 80

az containerapp up -g rg-aca -n svc-payments -e aca-env \
  --image mcr.microsoft.com/azuredocs/containerapps-helloworld:latest \
  --ingress external --target-port 80 \
  --dapr-enabled true --dapr-app-id payments --dapr-app-port 80
```

### Add a Dapr state store (example: Redis on Azure Cache)
- Provision Azure Cache for Redis and create a Dapr component YAML referencing it

### Pub/Sub
- Add a Dapr component for Service Bus and wire publish/subscribe between apps

### Cleanup
```bash
az group delete -n rg-aca -y --no-wait
```