# Common variables
account_name     = "digital-assistant"
app_name         = "cda"
component        = "poc"
application_name = "Digital Assistant POC"

# Tagging
cost_centre    = "JP556"
slo            = "critical"
tier           = "app"
application_id = "Digital Assistant"
# description    = "Calvary Care first AI digital Assistant"
# stop_start_schedule = "24x7"
# patching_strategy   = "inplace"
# maintenance_window  = "sat:01:00-sun:16:00"
# backup_frequency    = "silver"

# Repository
source_repo = "aws-digitalassistant-infra"

# Migration and management tags
# map_migrated       = "migFPT3CIFJ3Y"
managed_by_default = "OpenTofu"

# Network Edge Variables
networkedge_aws_account_id = "637423464390"

# Network Edge ALB Configuration (Central Ingress Account)
# These values are for the ALB deployed in the network edge account
alb_vpc_id = "vpc-0c0f72e6c6cdf8c07" # Central Ingress vpc-d-infra-prod-ingress-apse2
alb_subnet_ids = [
  "subnet-0ea3c36a36afd435f", # subnet-protected-apse2-a (for ALB)
  "subnet-0a39e6aeaabb89da0"  # subnet-protected-apse2-b (for ALB)
]

networkedge_vpc_cidrs = [
  "10.245.209.0/24", # subnet-protected-apse2-a
  "10.245.210.0/24", # subnet-protected-apse2-b
  "10.245.211.0/24"  # subnet-protected-apse2-c
]

cloudflare_pl = ["pl-080c3fdab6a42d749"] # as created in NetworkEdge Account

# Opensearch

domain_name              = "digitalassistant"
engine_version           = "OpenSearch_3.5"
instance_type            = "r6g.large.search"
dedicated_master_enabled = true


# Workload ALB Common configuration

albs = {
  fe-alb = {
    scheme                           = "internal"
    internal                         = true
    enable_cross_zone_load_balancing = true
    # subnet_ids - getting info from data

    target_groups = {
      dev-prtl-fe = {
        port     = 80
        protocol = "TCP"
        # vpc_id              =
        target_type          = "ip"
        deregistration_delay = 30

        health_check = {
          enabled             = true
          healthy_threshold   = 2
          unhealthy_threshold = 2
          interval            = 30
          timeout             = 5
          protocol            = "HTTP"
          port                = "traffic-port"
          path                = "/"
          matcher             = "200"
        }
      }
    }

    listeners = {
      tcp_80 = {
        port     = 80
        protocol = "TCP"
      }
    }
  }
}

ecrs = {
  notes-fe = {
    app_component = "notes-fe"
  }
  chat-fe = {
    app_component = "chat-fe"
  }
  portal-fe = {
    app_component = "portal-fe"
  }
  notes-be = {
    app_component = "notes-be"
  }
  chat-be = {
    app_component = "chat-be"
  }
  portal-be = {
    app_component = "portal-be"
  }
}
