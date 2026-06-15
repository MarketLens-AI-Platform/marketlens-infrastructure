variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "cluster_name" {
  description = "Name of the EKS cluster"
  type        = string
  default     = "marketlens-eks"
}

variable "cluster_version" {
  description = "Kubernetes version for the EKS cluster"
  type        = string
  default     = "1.30"
}

variable "ingestion_bucket_name" {
  description = "Name of the S3 bucket for raw ingestion data"
  type        = string
  default     = "marketlens-raw-ingestion-v110"
}

variable "mlops_artifacts_bucket_name" {
  description = "Name of the S3 bucket for MLOps artifacts"
  type        = string
  default     = "marketlens-mlops-artifacts-v110"
}
