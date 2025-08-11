## Azure DevOps & SRE Project Suite (Azure-focused)

A curated set of 10 hands-on projects to build real-world DevOps/SRE skills on Azure. Each project lives in its own folder with documentation, architecture, and step-by-step guides.

### Projects

1. 01 — AKS + ACR + Key Vault with Terraform
   - Folder: `01-azure-terraform-aks-acr-keyvault`
   - Provision a production-ready baseline: Azure Kubernetes Service (AKS), Azure Container Registry (ACR), and Azure Key Vault using Terraform.

2. 02 — GitOps on AKS with Flux v2
   - Folder: `02-aks-gitops-flux`
   - Manage AKS workloads declaratively with Flux v2, Kustomize, and image automation.

3. 03 — Azure DevOps CI/CD for .NET to AKS
   - Folder: `03-azure-devops-cicd-dotnet-to-aks`
   - Build, containerize, and deploy a .NET microservice to AKS using Azure DevOps YAML pipelines and Helm.

4. 04 — Observability on AKS (Prometheus, Grafana, Loki)
   - Folder: `04-observability-aks-prometheus-grafana-loki`
   - Install kube-prometheus-stack, Grafana, Loki/Promtail, and wire alerts to Teams.

5. 05 — Azure Policy & Cost Governance
   - Folder: `05-azure-policy-cost-governance`
   - Enforce tagging, deny risky configs, and set budgets/alerts with Policy, RBAC, and Cost Management.

6. 06 — Chaos Engineering on AKS with Chaos Mesh
   - Folder: `06-chaos-engineering-aks-chaos-mesh`
   - Run network/cpu/memory/pod chaos experiments and validate SLOs.

7. 07 — Serverless with Azure Functions (Durable)
   - Folder: `07-serverless-azure-functions-durable`
   - Build an event-driven, durable workflow with Functions + Key Vault + App Insights.

8. 08 — Azure Container Apps with Dapr
   - Folder: `08-azure-container-apps-dapr`
   - Deploy microservices on Azure Container Apps using Dapr for state, pub/sub, and service invocation.

9. 09 — Data Pipeline with Azure Data Factory (Bicep)
   - Folder: `09-data-pipeline-adf-bicep`
   - Provision ADF via Bicep, Git integrate, and build a copy pipeline with parameterized environments.

10. 10 — Security: Key Vault + Managed Identity
   - Folder: `10-security-keyvault-managed-identity`
   - Use system-assigned managed identities to securely access secrets and rotate keys.

### Prerequisites
- Azure subscription Owner/Contributor access for a sandbox RG
- Azure CLI >= 2.60, kubectl, Helm 3, Terraform >= 1.5
- Optional: Azure DevOps org, GitHub account, Docker

### How to use
- Enter any project folder and follow its `README.md`.
- Most projects can be completed independently; some optionally build on 01.

### Cleanup
- Each project includes a cleanup section. Always destroy when done to avoid costs.