resource "aws_s3_bucket" "demo" {
  bucket = var.bucket_name
  force_destroy = true
}

output "bucket_name" {
  description = "Created S3 bucket name"
  value       = aws_s3_bucket.demo.bucket
}