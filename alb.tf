# Frontend and backend ALB

module "alb" {
  for_each = var.albs
  source   = "git::git@github.com:calvarycare/aws-tofu-module-alb.git?ref=v1.1.0"

  app_name         = format("%s-%s", var.app_name, each.value.tier)
  environment      = var.environment
  environment_code = var.environment_code

  vpc_id = local.vpc_id
  # 1 AZ for non prod and 2 AZs for prod
  subnet_ids         = var.environment == "nonprod" ? [local.prv_subnet_a_cidr] : [local.prv_subnet_a_cidr, local.prv_subnet_b_cidr]
  security_group_ids = module.security_groups_alb.security_group_ids["alb"]
  target_groups      = each.value.target_groups
  listeners          = each.value.listeners
  listener_rules     = each.value.listener_rules

  # common configuration
  enable_deletion_protection       = var.environment == "prod"
  enable_cross_zone_load_balancing = true
  common_tags                      = module.standard_tags_security_networkedge.tags
}
