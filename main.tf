module "vpc" {
  source     = "./modules/vpc"
  vpc_cidr   = var.vpc_cidr
  aws_region = var.aws_region
}

module "eks" {
  source          = "./modules/eks"
  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  vpc_id          = module.vpc.vpc_id
  private_subnets = module.vpc.private_subnets
}

module "s3" {
  source                      = "./modules/s3"
  ingestion_bucket_name       = var.ingestion_bucket_name
  mlops_artifacts_bucket_name = var.mlops_artifacts_bucket_name
}

module "iam_irsa" {
  source                     = "./modules/iam_irsa"
  oidc_provider_arn          = module.eks.oidc_provider_arn
  oidc_provider              = module.eks.oidc_provider
  ingestion_bucket_arn       = module.s3.ingestion_bucket_arn
  mlops_artifacts_bucket_arn = module.s3.mlops_artifacts_bucket_arn
}
