# 01 — Dockerize a Sample App

This guide builds and runs a minimal Node.js HTTP server via Docker.

## 1) Explore the example
- Path: `examples/hello-node`
- Files:
  - `app.js`: basic HTTP server
  - `package.json`: start script
  - `Dockerfile`: container build

## 2) Build the image
```bash
cd examples/hello-node
docker build -t hello-node:local .
```

## 3) Run the container
```bash
docker run --rm -p 3000:3000 hello-node:local
```

In another terminal, verify:
```bash
curl -s http://localhost:3000
```
You should see: `Hello from Node!`

## 4) Tag and push (optional)
- Docker Hub:
  ```bash
export DOCKER_USER="your-dockerhub-username"
docker tag hello-node:local docker.io/$DOCKER_USER/hello-node:latest
docker login -u "$DOCKER_USER"
docker push docker.io/$DOCKER_USER/hello-node:latest
  ```
- GitHub Container Registry:
  ```bash
export GH_USER="your-github-username"
docker tag hello-node:local ghcr.io/$GH_USER/hello-node:latest
echo "$GITHUB_TOKEN" | docker login ghcr.io -u "$GH_USER" --password-stdin
docker push ghcr.io/$GH_USER/hello-node:latest
  ```

Next: wire this into CI — see `docs/02-ci-cd-github-actions.md`.