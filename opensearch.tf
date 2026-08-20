# Opensearch
module "opensearch" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-opensearch.git?ref=v1.2.0"

  domain_name = var.domain_name
  environment_code = var.environment_code
  environment = format("%s-%s", var.environment_code, var.environment) # to differentiate sit and dev
  engine_version = var.engine_version
  instance_type = var.instance_type
  instance_count = var.environment == "nonprod" ? 1 : 3
  dedicated_master_enabled = false
  kms_key_id = module.kms.kms_key_arns["ecs-encryption"]
  ebs_volume_size = var.ebs_volume_size
  subnet_ids = var.environment == "nonprod" ? [local.data_subnet_a_id] : [local.data_subnet_a_id, local.data_subnet_b_id, local.data_subnet_c_id]
  security_group_ids = [module.security_groups_opensearch.security_group_ids["es"]]
  tags   = module.standard_tags_containers.tags # we may want to revisit the tag module
}
