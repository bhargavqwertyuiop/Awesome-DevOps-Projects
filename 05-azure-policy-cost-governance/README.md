## Project 05 — Azure Policy & Cost Governance

Enforce guardrails with Azure Policy, standardize tags, and configure budgets/alerts.

### Prerequisites
- Owner/Contributor on target subscription
- Azure CLI

### Tagging standard (suggested)
- `owner`, `env`, `costCenter`, `app`, `dataClassification`

### Apply policies (examples)
```bash
# Deny public IP on NICs
az policy assignment create -n deny-public-ip \
  --policy "/providers/Microsoft.Authorization/policyDefinitions/2ec3f2db-44f5-4c62-bc03-8f3c8ea0b1cf" \
  --scope "/subscriptions/<SUB_ID>"

# Require tags
az policy assignment create -n require-tags \
  --policy "/providers/Microsoft.Authorization/policyDefinitions/9a1f75a2-8c1c-4b76-9c56-d9c6a9e38c9d" \
  --params '{"tagName":{"value":"owner"}}' \
  --scope "/subscriptions/<SUB_ID>"
```

### Budgets
```bash
az consumption budget create \
  --name monthly-lab --category cost --amount 50 \
  --time-grain monthly \
  --start-date 2025-01-01 --end-date 2025-12-31 \
  --subscription <SUB_ID> \
  --notifications '{"Actual_GreaterThan_80_Percent":{"enabled":true,"operator":"GreaterThan","threshold":80,"contactEmails":["you@example.com"]}}'
```

### Remediation
- After policy assignment, create remediation tasks to fix non-compliant resources

### Cleanup
```bash
az policy assignment list --query "[].name" -o tsv | xargs -I{} az policy assignment delete -n {}
```