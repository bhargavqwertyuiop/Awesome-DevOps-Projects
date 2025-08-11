## Project 10 — Security: Key Vault + Managed Identity

Use system-assigned managed identities to securely access secrets in Key Vault from compute (AKS, Functions, or VM).

### Prerequisites
- An app (pod, function, or VM) to run code
- Azure CLI

### Provision Key Vault and secret
```bash
az group create -n rg-sec -l eastus
az keyvault create -n kv-sec-01 -g rg-sec -l eastus --enable-rbac-authorization true
az keyvault secret set --vault-name kv-sec-01 -n db-conn --value 'Server=tcp:...'
```

### Grant access to identity
- Enable system identity on the compute resource
- Assign `Key Vault Secrets User` role scope `kv-sec-01`
```bash
principalId=$(az functionapp identity assign -g rg-funcs -n func-durable-01 --query principalId -o tsv)
az role assignment create --assignee-object-id $principalId \
  --assignee-principal-type ServicePrincipal \
  --role 'Key Vault Secrets User' \
  --scope $(az keyvault show -n kv-sec-01 --query id -o tsv)
```

### Retrieve secret from code (C# example)
```csharp
using Azure.Identity;
using Azure.Security.KeyVault.Secrets;
var client = new SecretClient(new Uri("https://kv-sec-01.vault.azure.net"), new DefaultAzureCredential());
KeyVaultSecret secret = await client.GetSecretAsync("db-conn");
Console.WriteLine(secret.Value);
```

### Cleanup
```bash
az group delete -n rg-sec -y --no-wait
```