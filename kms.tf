# KMS Key for application encryption
module "kms" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-kms.git?ref=v1.0.1"

  app_name    = var.app_name
  environment = var.environment

  # Create a single KMS key for the application per environment
  kms_keys = {
    "ecs-encryption" = {
      description = "KMS key for ${var.app_name} ${var.environment} application encryption"
      # Follows naming convention: {app-name}-{environment}-{purpose}
      key_usage                = "ENCRYPT_DECRYPT"
      customer_master_key_spec = "SYMMETRIC_DEFAULT"

      # Key policy allowing root access and service usage
      policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
          {
            Sid    = "Enable IAM User Permissions"
            Effect = "Allow"
            Principal = {
              AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
            }
            Action   = "kms:*"
            Resource = "*"
          },
          {
            Sid    = "Allow ECS and S3 Service Usage"
            Effect = "Allow"
            Principal = {
              Service = ["ecs.amazonaws.com", "s3.amazonaws.com"]
            }
            Action = [
              "kms:Decrypt",
              "kms:DescribeKey",
              "kms:Encrypt",
              "kms:GenerateDataKey*",
              "kms:ReEncrypt*"
            ]
            Resource = "*"
          },
          {
            Sid    = "Allow CloudWatch Logs to use KMS"
            Effect = "Allow"
            Principal = {
              Service = "logs.ap-southeast-2.amazonaws.com"
            }
            Action = [
              "kms:Encrypt*",
              "kms:Decrypt*",
              "kms:ReEncrypt*",
              "kms:GenerateDataKey*",
              "kms:Describe*"
            ]
            Resource = "*"
            Condition = {
              ArnLike = {
                "kms:EncryptionContext:aws:logs:arn" = "arn:aws:logs:ap-southeast-2:${data.aws_caller_identity.current.account_id}:log-group:*"
              }
            }
          }
        ]
      })

      # Key rotation
      enable_key_rotation = true

      # Deletion settings
      deletion_window_in_days = var.environment == "nonprod" ? 7 : 30
    }
  }

  common_tags = module.standard_tags_security.tags
}
