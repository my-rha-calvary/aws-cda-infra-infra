module "ecr" {
  for_each = var.ecrs
  source = "git::git@github.com:calvarycare/aws-tofu-module-ecr.git?ref=chore/module"

# Naming Standard Inputs
  app_name      = var.app_name
  app_component = each.value.app_component
  common_tags   = module.standard_tags_containers.tags
}
