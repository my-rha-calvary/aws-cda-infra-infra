module "cda_ecs_clusters" {
  for_each = var.cda_ecs_clusters
  # source = "git::git@github.com:calvarycare/aws-tofu-module-ecscluster-fargate.git?ref=v1.3"
  source = "git::git@github.com:calvarycare/aws-tofu-module-ecscluster-fargate.git?ref=fix/cluster_name"

# Naming Standard Inputs
  app_name               = var.app_name
  environment            = var.environment_code
  identifier             = each.value.identifier

  # Telemetry and Logging
  enable_container_insights = true
  log_retention_days        = 365
  kms_key_id                = module.kms.kms_key_arns["ecs-encryption"]
  tags = module.standard_tags_containers.tags
}

module "cda_task_definitions" {
  for_each = var.cda_task_definitions

  source = "git::git@github.com:calvarycare/aws-tofu-module-ecs-task-definition.git?ref=feat/enable-efs"

  app_name         = var.app_name
  environment      = var.environment_code
  component        = each.value.component
  identifier       = each.value.identifier
  task_cpu         = each.value.task_cpu
  task_memory      = each.value.task_memory
  container_image  = "${data.aws_caller_identity.current.account_id}.dkr.ecr.${data.aws_region.current.region}.amazonaws.com/${var.app_name}/${each.key}:latest"
  container_port   = each.value.container_port
}

module "cda_ecs_service" {
  for_each = var.cda_ecs_services
  source = "git::git@github.com:calvarycare/aws-tofu-module-ecs-service.git?ref=v1.2.1"

  app_name            = var.app_name
  component           = each.key
  cluster_name        = endswith(each.key, "fe")? module.cda_ecs_clusters["front-end"].cluster_name : module.cda_ecs_clusters["back-end"].cluster_name
  environment         = var.environment_code
  desired_count       = var.environment == "nonprod"? 1 : 2
  task_definition_arn = module.cda_task_definitions[each.key].task_definition_arn
  target_group_arn    = endswith(each.key, "fe")? module.fe-alb["fe-alb"].target_group_arns[each.key] : module.be-alb["be-alb"].target_group_arns[each.key]
  container_name      = each.key # format("%s-%s", each.key, "container")
  container_port      = each.value.container_port

  private_subnet_ids = endswith(each.key, "fe")? [local.app_subnet_a_id, local.app_subnet_b_id] : [local.data_subnet_a_id, local.data_subnet_b_id]
  security_group_ids = endswith(each.key, "fe")? [module.security_groups_fe_ecs.security_group_ids["fe_ecs"]] : [module.security_groups_be_ecs.security_group_ids["be_ecs"]]
}
