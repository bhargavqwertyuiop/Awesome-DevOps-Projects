# 00 — Prerequisites

Install these tools on Linux. macOS users can substitute brew where appropriate.

## 1) Docker
- Install: https://docs.docker.com/engine/install/
- Post-install (no sudo):
  ```bash
sudo usermod -aG docker "$USER" && newgrp docker
  ```
- Verify:
  ```bash
docker info | sed -n '1,20p'
  ```

## 2) kubectl
- Install: https://kubernetes.io/docs/tasks/tools/
- Verify:
  ```bash
kubectl version --client
  ```

## 3) kind (local Kubernetes)
- Install:
  ```bash
curl -Lo ./kind https://kind.sigs.k8s.io/dl/v0.23.0/kind-linux-amd64
chmod +x ./kind && sudo mv ./kind /usr/local/bin/kind
  ```
- Verify:
  ```bash
kind --version
  ```

## 4) Helm
- Install:
  ```bash
curl https://raw.githubusercontent.com/helm/helm/main/scripts/get-helm-3 | bash
  ```
- Verify:
  ```bash
helm version
  ```

## 5) Terraform
- Install: https://developer.hashicorp.com/terraform/install
- Verify:
  ```bash
terraform version
  ```

## 6) AWS CLI (for LocalStack testing)
- Install: https://docs.aws.amazon.com/cli/latest/userguide/getting-started-install.html
- Verify:
  ```bash
aws --version
  ```

## 7) Node.js (optional, for examples)
- Install via nvm: https://github.com/nvm-sh/nvm
- Verify:
  ```bash
node -v && npm -v
  ```

## 8) LocalStack (Docker-based)
- Start S3-only LocalStack (on-demand):
  ```bash
docker run -d --name localstack -p 4566:4566 -e SERVICES=s3 localstack/localstack:latest
  ```
- Verify:
  ```bash
curl -s http://localhost:4566/health | jq .
  ```

You are ready to start the projects.