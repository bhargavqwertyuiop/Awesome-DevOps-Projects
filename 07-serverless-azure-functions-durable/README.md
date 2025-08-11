## Project 07 — Serverless with Azure Functions (Durable)

Build an event-driven Durable Functions workflow (fan-out/fan-in) with secure secret management and monitoring.

### Prerequisites
- Azure Functions Core Tools, Azure CLI, .NET 8 or Node.js
- Key Vault, Application Insights (can be provisioned here)

### Provision infra (CLI example)
```bash
az group create -n rg-funcs -l eastus
az storage account create -n <unique> -g rg-funcs -l eastus --sku Standard_LRS
az monitor app-insights component create -g rg-funcs -l eastus -a appi-funcs
az functionapp create -g rg-funcs -p y1 -c eastus -s <unique> -n func-durable-01 \
  --runtime dotnet --functions-version 4
```

### Durable Functions sample
- Orchestrator: schedules N activities (fan-out), aggregates results (fan-in)
- Activities: simple compute or HTTP call

### Local dev
```bash
func start
```

### Key Vault integration
- Enable system-assigned identity and grant `get` on secrets
```bash
az functionapp identity assign -g rg-funcs -n func-durable-01
az keyvault set-policy -n kv-funcs --object-id <principalId> --secret-permissions get list
```

### Deployment
```bash
func azure functionapp publish func-durable-01
```

### Cleanup
```bash
az group delete -n rg-funcs -y --no-wait
```