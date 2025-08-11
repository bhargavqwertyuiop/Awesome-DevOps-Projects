## Project 09 — Data Pipeline with Azure Data Factory (Bicep)

Provision ADF via Bicep and create a parameterized copy pipeline with Git integration.

### Prerequisites
- Azure CLI and Bicep
- Storage accounts for source/target

### Bicep (skeleton)
```bicep
param name string
param location string = 'eastus'
resource adf 'Microsoft.DataFactory/factories@2018-06-01' = {
  name: name
  location: location
  identity: { type: 'SystemAssigned' }
}
output adfName string = adf.name
```

### Deploy
```bash
az group create -n rg-adf -l eastus
az deployment group create -g rg-adf -f main.bicep -p name=adf-lab-01
```

### Git integration
- In ADF Studio, connect to GitHub or Azure Repos; use feature branches and publish

### Sample pipeline
- `CopyActivity` from Blob (source) to Data Lake (sink), with dataset parameters for `container` and `path`

### CI/CD
- Export ARM template from `adf_publish` branch and deploy to higher environments

### Cleanup
```bash
az group delete -n rg-adf -y --no-wait
```