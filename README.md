# Awesome DevOps Projects

A curated, hands-on path to practice core DevOps skills with step-by-step guides and runnable examples. Start small, build confidence, and layer in real-world tooling as you go.

## Quick start
- Ensure prerequisites are installed (Docker, kubectl, Helm, kind, Terraform). See `docs/00-prerequisites.md`.
- Pick a project from the list below and follow the linked guide.
- Use the `examples/` and `infra/` folders as ready-to-run references.

## Project guides
- 01: Dockerize a sample app — `docs/01-dockerize-a-sample-app.md`
- 02: CI/CD with GitHub Actions — `docs/02-ci-cd-github-actions.md`
- 03: Kubernetes with kind and Helm — `docs/03-kubernetes-kind-and-helm.md`
- 04: Terraform with LocalStack (S3) — `docs/04-terraform-with-localstack.md`
- 05: Monitoring with Prometheus & Grafana — `docs/05-monitoring-with-prometheus-grafana.md`
- 06: Logging with Loki — `docs/06-logging-with-loki.md`
- 07: GitOps with Argo CD — `docs/07-gitops-with-argocd.md`

More can be added incrementally (security scans, policy-as-code, cost, SLOs, etc.).

## Repo layout
- `docs/` — step-by-step guides
- `examples/` — minimal runnable app(s)
- `infra/` — infrastructure code examples (e.g., Terraform)
- `.github/workflows/` — sample CI workflows

## Suggested learning order
1) Docker → 2) CI → 3) Kubernetes + Helm → 4) Terraform → 5) Monitoring → 6) Logging → 7) GitOps

## Support
If you find issues or have suggestions, open an issue or PR.