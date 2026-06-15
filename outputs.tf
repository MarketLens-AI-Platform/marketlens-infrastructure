output "vpc_id" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "eks_cluster_endpoint" {
  description = "Endpoint for EKS control plane"
  value       = module.eks.cluster_endpoint
}

output "eks_cluster_name" {
  description = "Kubernetes Cluster Name"
  value       = module.eks.cluster_name
}

output "ingestion_bucket_arn" {
  description = "ARN of the raw ingestion S3 bucket"
  value       = module.s3.ingestion_bucket_arn
}

output "mlops_artifacts_bucket_arn" {
  description = "ARN of the MLOps artifacts S3 bucket"
  value       = module.s3.mlops_artifacts_bucket_arn
}

output "irsa_role_arn" {
  description = "ARN of the IAM role for IRSA"
  value       = module.iam_irsa.role_arn
}
