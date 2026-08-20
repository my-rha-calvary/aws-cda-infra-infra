# Common Variables
# AWS Configuration

variable "aws_region" {
  description = "AWS region to deploy resources into"
  type        = string
  default     = "ap-southeast-2"
}
# variable "workload_aws_account_id" {
#   description = "AWS Account ID for workload resources"
#   type        = string
# }

variable "networkedge_aws_account_id" {
  description = "AWS Account ID for network edge resources"
  type        = string
}

variable "account_name" {
  description = "The name of the AWS Accounts"
  type        = string
}

# Network Edge Variables
variable "alb_vpc_id" {
  description = "VPC ID for network edge ALB resources"
  type        = string
}

variable "alb_subnet_ids" {
  description = "List of subnet IDs for network edge ALB resources"
  type        = list(string)
}

variable "networkedge_vpc_cidrs" {
  description = "List of network edge VPC CIDR blocks for cross-account security group rules"
  type        = list(string)
  default     = []
}

variable "enable_edge_alb" {
  description = "Whether to enable Application Load Balancer"
  type        = bool
  default     = false
}

# Frontend and backend variable configuration
variable "albs" {
  description = "Network Load balancer configurations"

  type = map(object({
    tier                             = optional(string)
    iteration_number                 = optional(string)
    scheme                           = string
    enable_cross_zone_load_balancing = optional(bool, false)
    subnet_ids                       = optional(list(string))

    target_groups = map(object({
      port                 = number
      protocol             = string
      target_type          = string
      vpc_id               = optional(string)
      deregistration_delay = optional(number, 30)

      health_check = object({
        enabled             = bool
        healthy_threshold   = number
        unhealthy_threshold = number
        timeout             = number
        interval            = number
        path                = string
        port                = string
        protocol            = string
        matcher             = string
      })
    }))

    listeners = map(object({
      port     = number
      protocol = string
      default_actions = list(object({
        type = string
      fixed_response = optional(object({
        content_type = string
        message_body = optional(string, null)
        status_code  = string
      }))

      }))
    }))

    # Listener Rules
    listener_rules = optional(map(object({
      listener_key = string
      priority     = number
      actions = list(object({
        type             = string
        target_group_key = optional(string, null)
      }))
      conditions = list(object({
        host_header = optional(object({
          values = list(string)
        }))
      }))
    })), {})

  }))

  validation {
    # Checks if all provided tier values are either "fe" or "be"
    condition = alltrue([
      for alb in var.albs : contains(["fe", "be"], alb.tier)
    ])
    error_message = "The tier attribute must be either 'fe' or 'be'."
  }
}


# Tagging Variables
variable "cost_centre" {
  description = "Cost centre for billing"
  type        = string
  default     = "JP556"
}

variable "application_name" {
  description = "Application name for tagging"
  type        = string
  default     = "da"
}

variable "slo" {
  description = "Service Level Objective"
  type        = string
  default     = "critical"

  validation {
    condition     = contains(["basic", "standard", "critical"], var.slo)
    error_message = "SLO must be one of: basic, standard, critical."
  }
}

variable "tier" {
  description = "Application tier"
  type        = string
  default     = "app"
}

variable "source_repo" {
  description = "Source repository name"
  type        = string
  default     = "aws-mirth-infra"
}

variable "managed_by_default" {
  description = "Default managed by tag"
  type        = string
  default     = "OpenTofu"
}

variable "map_migrated" {
  description = "Migration map ID"
  type        = string
  default     = "migFPT3CIFJ3Y"
}
# Environment Configuration

variable "app_name" {
  type        = string
  description = "3-character application abbreviation (e.g., cda)"
  validation {
    condition     = length(var.app_name) == 3
    error_message = "The app_name must be exactly 3 characters per naming standards."
  }
}

variable "environment" {
  description = "Environment name"
  type        = string

  validation {
    condition     = contains(["nonprod", "dev", "sit", "prod"], var.environment)
    error_message = "Environment must be either 'sit' 'nonprod' or 'prod'."
  }
}

variable "environment_code" {
  description = "Environment code for naming convention"
  type        = string

  validation {
    condition     = contains(["n", "p", "c", "i", "t", "d"], var.environment_code)
    error_message = "Environment code must be either 'd' (dev), 'n' (nonprod), 'p' (prod), 'c' (Corporate Services), 'i' (Infrastructure), or 't' (Test). Case sensitive."
  }
}

# ECS Configuration
variable "enable_container_insights" {
  type        = bool
  description = "Enable CloudWatch Container Insights for the cluster"
  default     = true
}

variable "log_retention_days" {
  type        = number
  description = "Number of days to retain cluster execution logs"
  default     = 365
}

variable "component" {
  type        = string
  description = "3-character application abbreviation"
}

variable "desired_count" {
  type        = number
  description = "Number of days to retain cluster execution logs"
  default     = 1
}

variable "container_port" {
  type        = number
  description = "Number of days to retain cluster execution logs"
  default     = 80
}

variable "cpu" {
  type        = number
  description = "Number of days to retain cluster execution logs"
  default     = 512
}

variable "memory" {
  type        = number
  description = "Number of days to retain cluster execution logs"
  default     = 512
}

variable "container_image" {
  type        = string
  description = "Number of days to retain cluster execution logs"
  default     = "test"
}

variable "container_name" {
  type        = string
  description = "Number of days to retain cluster execution logs"
  default     = "test"
}



# ALB and SSL Configuration
variable "alb_scheme" {
  description = "ALB scheme (internet-facing or internal)"
  type        = string
  default     = "internet-facing"

  validation {
    condition     = contains(["internet-facing", "internal"], var.alb_scheme)
    error_message = "ALB scheme must be either 'internet-facing' or 'internal'."
  }
}

variable "alb_target_port" {
  description = "Target port for ALB target group"
  type        = number
  default     = 80
}

variable "alb_target_protocol" {
  description = "Target protocol for ALB target group"
  type        = string
  default     = "HTTP"

  validation {
    condition     = contains(["HTTP", "HTTPS"], var.alb_target_protocol)
    error_message = "Target protocol must be either 'HTTP' or 'HTTPS'."
  }
}

variable "alb_health_check_path" {
  description = "Health check path for ALB target group"
  type        = string
  default     = "/"
}

variable "alb_ssl_certificate_arn" {
  description = "SSL certificate ARN for HTTPS listener (optional, if null HTTPS listener will not be created)"
  type        = string
  default     = null
}

variable "alb_ssl_policy" {
  description = "SSL policy for HTTPS listener"
  type        = string
  default     = "ELBSecurityPolicy-TLS-1-2-2017-01"
}

variable "cloudflare_pl" {
  description = "Cloudflare Prefix List IDs for HTTPS listener"
  type        = list(string)
  default     = ["pl-080c3fdab6a42d749"]
}

## ECR Configuration
variable "ecrs" {
  description = "Network Load balancer configurations"

  type = map(object({
    app_component = string
  }))
}
# Route53 and Certificate Variables

variable "route53_public_hosted_zone_id" {
  description = "Route53 public hosted zone ID for certificate validation (optional)"
  type        = string
  default     = null
}

variable "route53_public_hosted_zone_record_name" {
  description = "Domain name for ACM certificate creation (optional)"
  type        = string
  default     = null
}

variable "portal_be_route53_public_hosted_zone_record_name" {
  description = "Domain name for ACM certificate creation (optional)"
  type        = string
  default     = null
}

variable "chat_fe_route53_public_hosted_zone_record_name" {
  description = "Domain name for ACM certificate creation (optional)"
  type        = string
  default     = null
}

variable "chat_be_route53_public_hosted_zone_record_name" {
  description = "Domain name for ACM certificate creation (optional)"
  type        = string
  default     = null
}

variable "notes_fe_route53_public_hosted_zone_record_name" {
  description = "Domain name for ACM certificate creation (optional)"
  type        = string
  default     = null
}

variable "notes_be_route53_public_hosted_zone_record_name" {
  description = "Domain name for ACM certificate creation (optional)"
  type        = string
  default     = null
}

# variable "internal_vpc_id" {
#   description = "VPC ID where EC2 instances will be created"
#   type        = string
# }

# variable "auto_stop_start" {
#   description = "EC2 and RDS power-cycle schedule (required for compute resources)"
#   type        = string
# }

# variable "auto_patching" {
#   description = "Whether the EC2 instance requires patching in-place or replacement (required for compute resources)"
#   type        = string
# }

# variable "auto_maintenancewindow" {
#   description = "Time that automated patches will be applied (required for compute resources, format: DDD:HH:MM-DDD:HH:MM)"
#   type        = string
# }

# variable "auto_aws_backup" {
#   description = "Frequency of data backups (required for compute resources)"
#   type        = string
# }

# # Variables for Opensearch

# variable "domain_name" {
#   description = "Name of the OpenSearch domain."
#   type        = string
# }

# variable "engine_version" {
#   description = "The version of OpenSearch to deploy."
#   type        = string
#   default     = "OpenSearch_2.13" # Recommended for latest k-NN vector search capabilities
# }

# variable "instance_type" {
#   description = "Instance type for the OpenSearch data nodes."
#   type        = string
#   default     = "r6g.large.search" # Graviton instances offer better price/performance
# }

# variable "instance_count" {
#   description = "Number of data nodes in the cluster."
#   type        = number
#   default     = 3
# }

# variable "dedicated_master_enabled" {
#   description = "Indicates whether dedicated master nodes are enabled for the cluster."
#   type        = bool
#   default     = true
# }

# variable "dedicated_master_count" {
#   description = "Number of dedicated master nodes in the cluster."
#   type        = number
#   default     = 3
# }

# variable "dedicated_master_type" {
#   description = "Instance type of the dedicated master nodes."
#   type        = string
#   default     = "c6g.large.search"
# }

# variable "ebs_volume_size" {
#   description = "Size of EBS volumes attached to data nodes (in GiB)."
#   type        = number
#   default     = 100
# }

# variable "subnet_ids" {
#   description = "List of VPC Subnet IDs for the OpenSearch endpoints. (Provide 1, 2, or 3 depending on AZ count)."
#   type        = list(string)
# }

# variable "security_group_ids" {
#   description = "List of VPC Security Group IDs to apply to the OpenSearch endpoints."
#   type        = list(string)
# }

# variable "master_user_arn" {
#   description = "The IAM User or Role ARN that will act as the master user for Fine-Grained Access Control."
#   type        = string
# }

# #### Other configuration that may be needed for a working infrastructure.
# variable "nlb_scheme" {
#   description = "NLB scheme (internet-facing or internal)"
#   type        = string
#   default     = "internal"

#   validation {
#     condition     = contains(["internet-facing", "internal"], var.nlb_scheme)
#     error_message = "NLB scheme must be either 'internet-facing' or 'internal'."
#   }
# }

# variable "nlb_target_port" {
#   description = "Target port for NLB target group"
#   type        = number
#   default     = 80
# }

# variable "nlb_target_protocol" {
#   description = "Target protocol for NLB target group"
#   type        = string
#   default     = "HTTP"

#   validation {
#     condition     = contains(["HTTP", "HTTPS"], var.nlb_target_protocol)
#     error_message = "Target protocol must be either 'HTTP' or 'HTTPS'."
#   }
# }

# variable "nlb_health_check_path" {
#   description = "Health check path for NLB target group"
#   type        = string
#   default     = "/"
# }

# ## Lambda Variables

# variable "lambdas" {
#   type = map(object({
#     function_name                  = string
#     description                    = string
#     package_type                   = string
#     filename                       = optional(string)
#     image_uri                      = optional(string)
#     memory_size                    = number
#     timeout                        = number
#     architectures                  = list(string)
#     publish                        = bool
#     reserved_concurrent_executions = number
#     kms_key_arn                    = optional(string)
#     runtime                        = optional(string)
#     handler                        = optional(string)
#   }))
# }

variable "cda_ecs_clusters" {
  description = "Map of ECS clusters to create"

  type = map(object({
    app_name                  = optional(string, null)
    enable_container_insights = optional(bool, true)
    log_retention_days        = optional(number, 365)
    kms_key_alias             = optional(string, "ecs-encryption")
    identifier                = optional(string, null)
  }))

  default = {}
}

variable "cda_task_definitions" {
  type = map(object({
    component       = string
    environment     = optional(string, null)
    task_cpu        = number
    task_memory     = number
    container_image = optional(string, null)
    container_port  = number
    identifier      = optional(string, null)

  }))
}

variable "cda_ecs_services" {
  type = map(object({
    # component           = string
    # cluster_name        = string
    #desired_count       = number
    # task_definition_key = string
    # nlb_key             = string
    # target_group_key    = string
    # container_name      = string
    container_port      = number
    #private_subnet_ids  = list(string)
    #security_group_ids  = list(string)
  }))
}

# variable "load_balancers" {
#   type = list(object({
#     target_group_arn = string
#     container_name   = string
#     container_port   = number
#   }))
#   default = []
# }

# Opensearch
variable "domain_name" {
  description = "The Opensearch domain name"
  type        = string
}

variable "engine_version" {
  description = "The version of OpenSearch to deploy."
  type        = string
  default     = "OpenSearch_3.5" # Recommended for latest k-NN vector search capabilities
}

variable "instance_type" {
  description = "Instance type for the OpenSearch data nodes."
  type        = string
  default     = "r6g.large.search" # Graviton instances offer better price/performance
}

variable "ebs_volume_size" {
  description = "Size of EBS volumes attached to data nodes (in GiB)."
  type        = number
  default     = 100
}

variable lambdas {
  type = map(object({
    version = string
    runtime = string
    handler = string
    description = string
    vpc_subnet_ids = optional(list(string), null)
    vpc_security_ids = optional(list(string), null)
  }))
}
