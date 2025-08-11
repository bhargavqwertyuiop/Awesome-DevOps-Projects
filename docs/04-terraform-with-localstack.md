# 04 — Terraform with LocalStack (S3)

Use Terraform to provision an S3 bucket against LocalStack.

## 1) Start LocalStack
```bash
docker rm -f localstack 2>/dev/null || true
docker run -d --name localstack -p 4566:4566 -e SERVICES=s3 localstack/localstack:latest
sleep 3
curl -s http://localhost:4566/health | jq .services.s3
```

## 2) Inspect the Terraform code
- Path: `infra/localstack-s3/`
  - `providers.tf`, `versions.tf`, `variables.tf`, `main.tf`

## 3) Initialize and apply
```bash
cd infra/localstack-s3
terraform init
terraform plan -var="bucket_name=demo-bucket-local"
terraform apply -auto-approve -var="bucket_name=demo-bucket-local"
```

## 4) Verify with AWS CLI
```bash
aws s3api list-buckets --endpoint-url http://localhost:4566
aws s3api head-bucket --bucket demo-bucket-local --endpoint-url http://localhost:4566
```

## 5) Destroy
```bash
terraform destroy -auto-approve -var="bucket_name=demo-bucket-local"
``` 

Next: add monitoring — `docs/05-monitoring-with-prometheus-grafana.md`.