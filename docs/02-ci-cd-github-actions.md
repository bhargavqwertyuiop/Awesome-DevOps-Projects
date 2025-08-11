# 02 — CI/CD with GitHub Actions

Add a basic CI workflow that builds the example Docker image on every push and PR.

## 1) Fork the repo
- Push your fork to GitHub.

## 2) Inspect the workflow
- Path: `.github/workflows/ci.yml`
- It uses `docker/build-push-action` to build `examples/hello-node`.

## 3) Run CI
- Commit and push. GitHub Actions should start automatically.
- View logs in your repo → Actions tab.

## 4) Optional: Push to a registry
- Add repository secrets for credentials as needed (e.g., `GHCR_TOKEN`, `DOCKERHUB_TOKEN`).
- Extend the workflow with `push: true` and `tags: ghcr.io/<user>/hello-node:<tag>`.

## 5) Local verification
```bash
cd examples/hello-node
docker build -t hello-node:local .
docker run --rm -p 3000:3000 hello-node:local
```

Move on to Kubernetes + Helm: `docs/03-kubernetes-kind-and-helm.md`.