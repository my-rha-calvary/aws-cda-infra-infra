module "lambda_package_s3" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-s3.git?ref=v1.0.1"
  app_name     = var.app_name
  environment  = var.environment
  aws_account_id = data.aws_caller_identity.current.account_id
  common_tags = module.standard_tags_storage.tags

  # Disable default bucket since we're creating custom buckets
  create_default_bucket = false

  # Create a single bucket for the application
  buckets = {
    "lambda-artifacts" = {
      description = "S3 Bucket for Lambda Artifcats"
      force_destroy = var.environment == "nonprod" ? true : false
      # Security settings
      versioning            = true
      encryption_type       = "aws:kms"
      encryption_kms_key_id = module.kms.kms_key_arns["ecs-encryption"]

      # Block public access
      public_access_block = true

      # Lifecycle configuration for cost optimization
      lifecycle_rules = var.environment == "nonprod" ? {
        "cleanup_old_versions" = {
          status                                 = "Enabled"
          noncurrent_version_expiration_days     = 30
          abort_incomplete_multipart_upload_days = 7
        }
      } : {}
    }
  }
}


resource "aws_s3_object" "lambda_artifacts" {
  for_each = var.lambdas
  bucket = module.lambda_package_s3.bucket_ids["lambda-artifacts"]
  key    = "${each.key}/lambda.${each.value.version}.zip"
  source = "${path.module}/lambda_package/${each.key}.${each.value.version}.zip"
}


module "lambdas" {
#   source = "git::git@github.com:calvarycare/aws-tofu-module-lambda.git?ref=v1.1.0"
#   account_id = data.aws_caller_identity.current.account_id
#   region = data.aws_region.current.region
#   function_name = format("%s-%s-%s-%s", var.app_name, "post_sales_force_appointment", var.environment_code, var.environment)
#   s3_bucket = module.lambda_package_s3.bucket_ids["lambda-artifacts"]
#   s3_key = format("%s.%s.%s", "post_sales_force_appointment_lambda/lambda", var.psfa_version, "zip")
#   runtime = "python3.14"
#   handler = "lambda_function.lambda_handler"
#   description = "test"
#   vpc_subnet_ids = var.environment == "nonprod" ? [local.data_subnet_a_id] : [local.data_subnet_a_id, local.data_subnet_b_id, local.data_subnet_c_id]
#   vpc_security_group_ids = [module.security_groups_opensearch.security_group_ids["es"]]
#   depends_on = [aws_s3_object.psfa]

  for_each = var.lambdas
  source = "git::git@github.com:calvarycare/aws-tofu-module-lambda.git?ref=v1.1.0"
  account_id = data.aws_caller_identity.current.account_id
  region = data.aws_region.current.region
  function_name = format("%s-%s-%s-%s", var.app_name, each.key, var.environment_code, var.environment)
  s3_bucket = module.lambda_package_s3.bucket_ids["lambda-artifacts"]
  s3_key = format("%s.%s.%s", "${each.key}/lambda", each.value.version, "zip")
  runtime = each.value.runtime
  handler = each.value.handler
  description = each.value.description
  vpc_subnet_ids = var.environment == "nonprod" ? [local.data_subnet_a_id] : [local.data_subnet_a_id, local.data_subnet_b_id, local.data_subnet_c_id]
  vpc_security_group_ids = [module.security_groups_opensearch.security_group_ids["es"]] #TODO: create lambda security group
  tags = module.standard_tags_containers.tags
  depends_on = [aws_s3_object.lambda_artifacts]
}

# module "post_sales_force_appointments_processor_lambda" {}

# module "sharepoint_document_analyzer_lambda" {}

# module "application_analytics_report_lambda" {}
