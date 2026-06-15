resource "aws_s3_bucket" "ingestion" {
  bucket        = var.ingestion_bucket_name
  force_destroy = true
}

resource "aws_s3_bucket_public_access_block" "ingestion" {
  bucket = aws_s3_bucket.ingestion.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket" "mlops" {
  bucket        = var.mlops_artifacts_bucket_name
  force_destroy = true
}

resource "aws_s3_bucket_public_access_block" "mlops" {
  bucket = aws_s3_bucket.mlops.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

variable "ingestion_bucket_name" {
  type = string
}

variable "mlops_artifacts_bucket_name" {
  type = string
}

output "ingestion_bucket_arn" {
  value = aws_s3_bucket.ingestion.arn
}

output "mlops_artifacts_bucket_arn" {
  value = aws_s3_bucket.mlops.arn
}
