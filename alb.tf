# Frontend and backend ALB
locals {
  fe_albs = {
    for k, v in var.albs : k => v if v.tier == "fe"
  }
  be_albs = {
    for k, v in var.albs : k => v if v.tier == "be"
  }
}



module "fe-alb" {
  for_each = local.fe_albs
  source   = "git::git@github.com:calvarycare/aws-tofu-module-alb.git?ref=v1.1.0"

  app_name         = var.app_name
  environment      = var.environment
  environment_code = var.environment_code
  iteration_number = format("%s-%s", each.value.tier, each.value.iteration_number)

  vpc_id = local.vpc_id
  subnet_ids         = [local.app_subnet_a_id, local.app_subnet_b_id]
  security_group_ids = [module.security_groups_fe_alb.security_group_ids["fe_alb"]]
  target_groups      = each.value.target_groups
  listeners          = each.value.listeners
  listener_rules     = each.value.listener_rules

  # common configuration
  enable_deletion_protection       = var.environment == "prod"
  enable_cross_zone_load_balancing = true
  common_tags                      = module.standard_tags_security_networkedge.tags
}


module "be-alb" {
  for_each = local.be_albs
  source   = "git::git@github.com:calvarycare/aws-tofu-module-alb.git?ref=v1.1.0"

  app_name         = var.app_name
  environment      = var.environment
  environment_code = var.environment_code
  iteration_number = format("%s-%s", each.value.tier, each.value.iteration_number)

  vpc_id = local.vpc_id
  subnet_ids         = [local.data_subnet_a_id, local.data_subnet_b_id]
  security_group_ids = [module.security_groups_be_alb.security_group_ids["be_alb"]]
  target_groups      = each.value.target_groups
  listeners          = each.value.listeners
  listener_rules     = each.value.listener_rules

  # common configuration
  enable_deletion_protection       = var.environment == "prod"
  enable_cross_zone_load_balancing = true
  common_tags                      = module.standard_tags_security_networkedge.tags
}
