variable "aws_access_key" {
  type        = string
  description = "AWS access key (dummy for LocalStack)"
  default     = "test"
}

variable "aws_secret_key" {
  type        = string
  description = "AWS secret key (dummy for LocalStack)"
  default     = "test"
}

variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "us-east-1"
}

variable "localstack_endpoint" {
  type        = string
  description = "LocalStack S3 endpoint"
  default     = "http://localhost:4566"
}

variable "bucket_name" {
  type        = string
  description = "Name of the S3 bucket"
}