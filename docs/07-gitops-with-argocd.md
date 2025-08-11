# 07 — GitOps with Argo CD

Install Argo CD on your cluster and sync a sample application from Git.

## 1) Install Argo CD
```bash
kubectl create namespace argocd || true
kubectl apply -n argocd -f https://raw.githubusercontent.com/argoproj/argo-cd/stable/manifests/install.yaml
kubectl -n argocd rollout status deploy/argocd-server --timeout=180s
```

## 2) Access the UI
```bash
kubectl -n argocd port-forward svc/argocd-server 8080:80
```
Open `http://localhost:8080`.

## 3) Get initial admin password
```bash
kubectl -n argocd get secret argocd-initial-admin-secret -o jsonpath="{.data.password}" | base64 -d; echo
```

## 4) Login with CLI (optional)
```bash
argocd login localhost:8080 --username admin --password <password> --insecure
```

## 5) Create an app from example repo
```bash
kubectl apply -n argocd -f - <<'YAML'
apiVersion: argoproj.io/v1alpha1
kind: Application
metadata:
  name: guestbook
spec:
  project: default
  source:
    repoURL: https://github.com/argoproj/argocd-example-apps
    targetRevision: HEAD
    path: guestbook
  destination:
    server: https://kubernetes.default.svc
    namespace: guestbook
  syncPolicy:
    automated: {}
YAML
```

## 6) Verify
```bash
kubectl get apps -n argocd
kubectl get pods -n guestbook
```

## 7) Cleanup
```bash
kubectl delete application guestbook -n argocd || true
kubectl delete ns guestbook || true
kubectl delete ns argocd || true
```