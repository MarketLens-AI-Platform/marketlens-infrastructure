# MarketLens Infrastructure

Terraform configuration to provision the AWS environment for MarketLens AI Platform v1.1.0.

## Overview

This repository provisions:
- **VPC**: Public and Private subnets with a NAT Gateway.
- **EKS Cluster**: Managed Kubernetes cluster in private subnets with a managed node group.
- **IAM IRSA**: IAM Roles for Service Accounts (IRSA) for secure access to AWS services from Kubernetes.
- **S3 Buckets**: 
  - Raw ingestion data bucket.
  - MLOps artifacts storage bucket.

## Prerequisites

- Terraform >= 1.5.0
- AWS CLI configured with appropriate credentials.
- `kubectl` for interacting with the EKS cluster.

## Usage

1. **Initialize Terraform:**
   ```bash
   terraform init
   ```

2. **Review the plan:**
   ```bash
   terraform plan
   ```

3. **Apply the changes:**
   ```bash
   terraform apply
   ```

4. **Update kubeconfig:**
   ```bash
   aws eks update-kubeconfig --region <region> --name <cluster_name>
   ```

## Repository Structure

- `main.tf`: Root configuration calling modules.
- `modules/`: Reusable child modules (vpc, eks, s3, iam_irsa).
- `providers.tf`: AWS and Kubernetes provider configurations.
- `versions.tf`: Version constraints.

## GitOps Lifecycle

This repository follows a strict dual-branch synchronized trunk model (`main` and `develop`).

### Branch Synchronization Policy
- All development happens on `develop`.
- `main` is always fast-forward merged from `develop`.
- Releases are tagged on the unified commit.
