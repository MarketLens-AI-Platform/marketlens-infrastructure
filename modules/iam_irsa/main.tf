resource "aws_iam_role" "s3_access" {
  name = "marketlens-s3-access-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRoleWithWebIdentity"
        Effect = "Allow"
        Principal = {
          Federated = var.oidc_provider_arn
        }
        Condition = {
          StringEquals = {
            "${var.oidc_provider}:sub" = "system:serviceaccount:default:marketlens-sa"
          }
        }
      },
    ]
  })
}

resource "aws_iam_policy" "s3_access" {
  name        = "marketlens-s3-access-policy"
  description = "Allows read/write access to MarketLens S3 buckets"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "s3:PutObject",
          "s3:GetObject",
          "s3:ListBucket",
          "s3:DeleteObject"
        ]
        Effect = "Allow"
        Resource = [
          var.ingestion_bucket_arn,
          "${var.ingestion_bucket_arn}/*",
          var.mlops_artifacts_bucket_arn,
          "${var.mlops_artifacts_bucket_arn}/*"
        ]
      },
    ]
  })
}

resource "aws_iam_role_policy_attachment" "s3_access" {
  policy_arn = aws_iam_policy.s3_access.arn
  role       = aws_iam_role.s3_access.name
}

variable "oidc_provider_arn" {
  type = string
}

variable "oidc_provider" {
  type = string
}

variable "ingestion_bucket_arn" {
  type = string
}

variable "mlops_artifacts_bucket_arn" {
  type = string
}

output "role_arn" {
  value = aws_iam_role.s3_access.arn
}
