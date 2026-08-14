# Tags for security resources (IAM, KMS, Security Groups) - using workload provider
module "standard_tags_security" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-tag.git?ref=v1.0.12"


  resource_type        = "security"
  bus_cost_centre      = var.cost_centre
  bus_application_name = var.application_name
  ops_env              = var.environment

  # Security resources typically don't have auto stop/start, patching, or backup
  auto_stop_start        = null
  auto_patching          = null
  auto_maintenancewindow = null
  auto_aws_backup        = null

  # Optional management tags
  managed_by_default   = var.managed_by_default
  map_migrated_default = var.map_migrated

  additional_tags = {
    source_repo = var.source_repo
    tier        = var.tier
  }
}

# Tags for Storage resources (Storage)
module "standard_tags_storage" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-tag.git?ref=v1.0.12"


  resource_type        = "storage"
  bus_cost_centre      = var.cost_centre
  bus_application_name = var.application_name
  ops_env              = var.environment

  auto_stop_start        = null
  auto_patching          = null
  auto_maintenancewindow = null
  auto_aws_backup        = "NA" # var.auto_aws_backup

  # Optional management tags
  managed_by_default   = var.managed_by_default
  map_migrated_default = var.map_migrated

  additional_tags = {
    source_repo = var.source_repo
    tier        = var.tier
  }
}

# Tags for ECS resources (ECS cluster, Task Definition & Service)
# module "standard_tags_compute" {
#   source = "git::git@github.com:calvarycare/aws-tofu-module-tag.git?ref=v1.0.12"


#   resource_type        = "compute"
#   bus_cost_centre      = var.cost_centre
#   bus_application_name = var.application_name
#   ops_env              = var.environment

#   auto_stop_start        = null # var.auto_stop_start
#   auto_patching          = null # var.auto_patching
#   auto_maintenancewindow = null # var.auto_maintenancewindow
#   auto_aws_backup        = null # var.auto_aws_backup

#   # Optional management tags
#   managed_by_default   = var.managed_by_default
#   map_migrated_default = var.map_migrated

#   additional_tags = {
#     source_repo = var.source_repo
#     tier        = var.tier
#   }
# }

# Tags for network resources
module "standard_tags_network" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-tag.git?ref=v1.0.12"


  resource_type        = "network"
  bus_cost_centre      = var.cost_centre
  bus_application_name = var.application_name
  ops_env              = var.environment

  # Network resources typically don't have auto stop/start, patching, or backup
  auto_stop_start        = null
  auto_patching          = null
  auto_maintenancewindow = null
  auto_aws_backup        = null

  # Optional management tags
  managed_by_default   = var.managed_by_default
  map_migrated_default = var.map_migrated

  additional_tags = {
    source_repo = var.source_repo
    tier        = "lb" # Load balancer tier for network resources
  }
}

# Tags for network resources (ALB, Security Groups) - using networkedge provider
module "standard_tags_network_networkedge" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-tag.git?ref=v1.0.12"
  providers = {
    aws = aws.networkedge
  }

  resource_type        = "network"
  bus_cost_centre      = var.cost_centre
  bus_application_name = var.application_name
  ops_env              = var.environment

  # Network resources typically don't have auto stop/start, patching, or backup
  auto_stop_start        = null
  auto_patching          = null
  auto_maintenancewindow = null
  auto_aws_backup        = null

  # Optional management tags
  managed_by_default   = var.managed_by_default
  map_migrated_default = var.map_migrated

  additional_tags = {
    source_repo = var.source_repo
    tier        = "lb" # Load balancer tier for network resources (ALB)
  }
}

# Tags for security resources (Security Groups) - using networkedge provider
module "standard_tags_security_networkedge" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-tag.git?ref=v1.0.12"
  providers = {
    aws = aws.networkedge
  }

  resource_type        = "security"
  bus_cost_centre      = var.cost_centre
  bus_application_name = var.application_name
  ops_env              = var.environment

  # Security resources typically don't have auto stop/start, patching, or backup
  auto_stop_start        = null
  auto_patching          = null
  auto_maintenancewindow = null
  auto_aws_backup        = null

  # Optional management tags
  managed_by_default   = var.managed_by_default
  map_migrated_default = var.map_migrated

  additional_tags = {
    source_repo = var.source_repo
    tier        = var.tier
  }
}

# Tags for security resources (IAM, KMS, Security Groups) - using workload provider
module "standard_tags_containers" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-tag.git?ref=feat/containers"


  resource_type        = "containers"
  bus_cost_centre      = var.cost_centre
  bus_application_name = var.application_name
  ops_env              = var.environment

  # Security resources typically don't have auto stop/start, patching, or backup
  auto_stop_start        = null
  auto_patching          = null
  auto_maintenancewindow = null
  auto_aws_backup        = null

  # Optional management tags
  managed_by_default   = var.managed_by_default
  map_migrated_default = var.map_migrated

  additional_tags = {
    source_repo = var.source_repo
    tier        = var.tier
  }
}
