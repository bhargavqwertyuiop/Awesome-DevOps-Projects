## Project 03 — Azure DevOps CI/CD for .NET to AKS

Build, scan, and deploy a .NET Web API to AKS using Azure DevOps pipelines. Uses ACR for images and Helm for deployment.

### Prerequisites
- Project 01 (AKS + ACR) recommended
- Azure DevOps organization and project
- Service connection to Azure (ARM) with access to RG/AKS/ACR
- Docker, .NET 8 SDK locally if you build/test

### Pipeline overview
- CI: restore, build, test, container build, push to ACR, publish artifact
- CD: Helm upgrade to AKS using ACR image tag from CI

### Example azure-pipelines.yml (skeleton)
```yaml
trigger:
  branches: { include: [ main ] }

variables:
  acrName: 'acraks01'
  imageName: 'webapi'
  chartPath: 'deploy/helm/webapi'

stages:
- stage: CI
  jobs:
  - job: build_and_push
    pool: { vmImage: 'ubuntu-latest' }
    steps:
    - task: DotNetCoreCLI@2
      inputs: { command: 'restore', projects: '**/*.csproj' }
    - task: DotNetCoreCLI@2
      inputs: { command: 'build', projects: '**/*.csproj', arguments: '--configuration Release' }
    - task: DotNetCoreCLI@2
      inputs: { command: 'test', projects: '**/*Tests/*.csproj' }
    - task: AzureCLI@2
      displayName: 'ACR login and build'
      inputs:
        azureSubscription: 'svc-conn-azure'
        scriptType: bash
        scriptLocation: inlineScript
        inlineScript: |
          az acr login -n $(acrName)
          tag=$(Build.SourceVersion)
          docker build -t $(acrName).azurecr.io/$(imageName):$tag .
          docker push $(acrName).azurecr.io/$(imageName):$tag
          echo "##vso[task.setvariable variable=imageTag;isOutput=true]$tag"

- stage: CD
  dependsOn: CI
  jobs:
  - deployment: deploy_to_aks
    environment: 'aks01.staging'
    strategy:
      runOnce:
        deploy:
          steps:
          - task: AzureCLI@2
            inputs:
              azureSubscription: 'svc-conn-azure'
              scriptType: bash
              scriptLocation: inlineScript
              inlineScript: |
                az aks get-credentials -g rg-aks01 -n aks01 --overwrite-existing
                helm upgrade --install webapi $(chartPath) \
                  --namespace web \
                  --create-namespace \
                  --set image.repository=$(acrName).azurecr.io/$(imageName) \
                  --set image.tag=$(Build.SourceVersion)
```

### Secrets and configuration
- Use Variable Groups linked to Key Vault for secrets (e.g., DB connection strings)
- Helm values files per environment (staging/prod)

### Verification
```bash
kubectl -n web get deploy,po,svc
```

### Cleanup
- Delete the Helm release: `helm uninstall webapi -n web`