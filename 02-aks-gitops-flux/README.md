## Project 02 — GitOps on AKS with Flux v2

Manage AKS workloads declaratively with Flux v2. This project bootstraps Flux, sets up Kustomize overlays, and enables image automation for container updates.

### Prerequisites
- Completed Project 01 (AKS cluster) or any AKS kubeconfig
- `flux` CLI, `kubectl`, `helm`, GitHub account (or Azure Repos)

### Repo structure (suggested)
```
clusters/
  prod/
    kustomization.yaml
    namespaces.yaml
    apps/
      payments/
      webapi/
  staging/
infra/
  helm-repos/
  sources/
apps/
  webapi/
    kustomization.yaml
    deployment.yaml
    service.yaml
```

### Steps
1. Bootstrap Flux into AKS
   ```bash
   flux check --pre
   flux bootstrap github \
     --owner <gh-org-or-user> \
     --repository aks-gitops \
     --branch main \
     --path clusters/staging \
     --personal
   ```
2. Define Sources and Kustomizations
   - Create `GitRepository`/`HelmRepository` sources
   - Create `Kustomization` objects for namespaces and apps
3. Enable image automation
   - Add `ImageRepository` and `ImagePolicy`
   - Use `ImageUpdateAutomation` to update image tags in manifests
4. Progressive delivery
   - Use `helm-controller` or `kustomize-controller` with canary strategies (Flagger optional)

### Verification
```bash
flux get sources all
flux get kustomizations -A
kubectl get pods -A
```

### Rollbacks
- Revert the Git commit; Flux reconciles back to desired state

### Cleanup
```bash
flux uninstall --silent
```