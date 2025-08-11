## Project 01 — AKS + ACR + Key Vault with Terraform

Provision a production-ready AKS cluster wired to ACR and Key Vault using Terraform. Includes network baseline, RBAC, and outputs for downstream projects.

### Architecture
- AKS (system + user nodepools)
- Azure CNI or CNI Overlay (configurable)
- ACR (admin disabled) with AKS pull permissions
- Key Vault for secrets with RBAC enabled
- Optional: Azure Application Gateway Ingress Controller (AGIC)

### Prerequisites
- Azure CLI, Terraform >= 1.5, kubectl, Helm
- Permissions: Contributor on target subscription
- Locally: Docker if you’ll build images later

### Variables (suggested)
- `location`, `resource_group_name`
- `aks_name`, `kubernetes_version`, `nodepool_config`
- `acr_name`, `key_vault_name`
- `network_cidr`, `subnet_cidrs`, `enable_agic`

### Getting started
1. Login and set subscription
   ```bash
   az login
   az account set --subscription "<SUBSCRIPTION_NAME_OR_ID>"
   ```
2. Create backend RG and storage for Terraform state (optional but recommended)
   ```bash
   az group create -n tfstate-rg -l eastus
   az storage account create -n <unique> -g tfstate-rg -l eastus --sku Standard_LRS
   az storage container create -n tfstate --account-name <unique>
   ```
3. Initialize and apply
   ```bash
   terraform init \
     -backend-config="resource_group_name=tfstate-rg" \
     -backend-config="storage_account_name=<unique>" \
     -backend-config="container_name=tfstate" \
     -backend-config="key=project01.tfstate"

   terraform apply -auto-approve \
     -var="location=eastus" \
     -var="resource_group_name=rg-aks01" \
     -var="aks_name=aks01" \
     -var="acr_name=acraks01" \
     -var="key_vault_name=kv-aks01"
   ```
4. Get kubeconfig and test
   ```bash
   az aks get-credentials -g rg-aks01 -n aks01 --overwrite-existing
   kubectl get nodes
   ```

### Outputs (examples)
- `aks_kubelet_identity_id`
- `acr_id`
- `key_vault_uri`
- `resource_group_name`

### Security hardening
- Disable local accounts on AKS; use AAD RBAC
- Private cluster (optional), API server authorized IPs
- ACR private endpoints (optional)
- Key Vault RBAC + purge protection

### Costs and clean up
- This creates paid resources. When done:
  ```bash
  terraform destroy -auto-approve
  ```

### Stretch goals
- Add AGIC and WAF policy
- Add availability zones and nodepool taints
- Integrate with Azure Monitor managed Prometheus