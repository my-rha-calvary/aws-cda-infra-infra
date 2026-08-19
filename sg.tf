module "security_groups_edge_alb" {
  count  = var.enable_edge_alb ? 1 : 0
  source = "git::git@github.com:calvarycare/aws-tofu-module-sg.git?ref=v1.0.1"
  providers = {
    aws = aws.networkedge
  }

  app_name    = var.app_name
  environment = var.environment
  vpc_id      = local.vpc_id

  security_groups = {
    edge_alb = {
      description = "Security group for ${var.app_name} ALB"

      # Ingress rules for ECS
      ingress_rules = merge(
        # HTTPs from Application cloud (port 443)
        {
          http = {
            from_port       = 80
            to_port         = 80
            protocol        = "tcp"
            prefix_list_ids = "${var.cloudflare_pl}"
            description     = "Ingress ${var.app_name} ALB"
          }
        }
      )

      # Egress rules for ECS
      egress_rules = {
        all_outbound = {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
          description = "Allow all egress"
        }
      }
    }
  }
}

module "security_groups_fe_alb" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-sg.git?ref=v1.0.1"

  app_name    = var.app_name
  environment = var.environment
  vpc_id      = local.vpc_id

  security_groups = {
    fe_alb = {
      description = "Security group for ${var.app_name} FE ALB"

      # Ingress rules for ECS
      ingress_rules = merge(
        # HTTPs from Application cloud (port 443)
        {
          http = {
            from_port   = 80
            to_port     = 80
            protocol    = "tcp"
            cidr_blocks = "${var.networkedge_vpc_cidrs}"
            description = "Ingress ${var.app_name} ALB"
          }
        }
      )

      # Egress rules for ECS
      egress_rules = {
        all_outbound = {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
          description = "Allow all egress"
        }
      }
    }
  }
}

module "security_groups_be_alb" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-sg.git?ref=v1.0.1"

  app_name    = var.app_name
  environment = var.environment
  vpc_id      = local.vpc_id

  security_groups = {
    be_alb = {
      description = "Security group for ${var.app_name} BE ALB"

      # Ingress rules for ECS
      ingress_rules = merge(
        # HTTPs from Application cloud (port 443)
        {
          http = {
            from_port   = 80
            to_port     = 80
            protocol    = "tcp"
            source_security_group_id = "${module.security_groups_fe_ecs.security_group_ids["fe_ecs"]}"
            description = "Ingress ${var.app_name} ALB"
          }
        }
      )

      # Egress rules for ECS
      egress_rules = {
        all_outbound = {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
          description = "Allow all egress"
        }
      }
    }
  }
}


module "security_groups_fe_ecs" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-sg.git?ref=v1.0.1"

  app_name    = var.app_name
  environment = var.environment
  vpc_id      = local.vpc_id

  security_groups = {
    fe_ecs = {
      description = "Security group for ${var.app_name} ECS"

      # Ingress rules for ECS
      ingress_rules = merge(
        # HTTPs from Application cloud (port 443)
        {
          http = {
            from_port                = 80
            to_port                  = 80
            protocol                 = "tcp"
            source_security_group_id =  "${module.security_groups_fe_alb.security_group_ids["fe_alb"]}"
            description              = "Ingress ${var.app_name} ECS"
          }
        }
      )
      # Egress rules for ECS
      egress_rules = {
        all_outbound = {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
          description = "Allow all egress"
        }
      }
    }
  }
}



module "security_groups_be_ecs" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-sg.git?ref=v1.0.1"

  app_name    = var.app_name
  environment = var.environment
  vpc_id      = local.vpc_id

  security_groups = {
    be_ecs = {
      description = "Security group for ${var.app_name} BE ECS"

      # Ingress rules for ECS
      ingress_rules = merge(
        # HTTPs from Application cloud (port 443)
        {
          http = {
            from_port                = 80
            to_port                  = 80
            protocol                 = "tcp"
            source_security_group_id =  "${module.security_groups_be_alb.security_group_ids["be_alb"]}"
            description              = "Ingress ${var.app_name} ECS"
          }
        }
      )

      # Egress rules for ECS
      egress_rules = {
        all_outbound = {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
          description = "Allow all egress"
        }
      }
    }
  }
}


module "security_groups_opensearch" {
  source = "git::git@github.com:calvarycare/aws-tofu-module-sg.git?ref=v1.0.1"

  app_name    = var.app_name
  environment = var.environment
  vpc_id      = local.vpc_id

  security_groups = {
    es = {
      description = "Security group for ${var.app_name} Opensearch"

      ingress_rules = merge(
        {
          http = {
            from_port                = 443
            to_port                  = 443
            protocol                 = "tcp"
            source_security_group_id =  "${module.security_groups_be_ecs.security_group_ids["be_ecs"]}"
            description              = "Ingress ${var.app_name} Opensearch"
          }
        }
      )

      # Egress rules for ECS
      egress_rules = {
        all_outbound = {
          from_port   = 0
          to_port     = 0
          protocol    = "-1"
          cidr_blocks = ["0.0.0.0/0"]
          description = "Allow all egress"
        }
      }
    }
  }
}
