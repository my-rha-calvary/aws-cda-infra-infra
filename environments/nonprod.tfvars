aws_region       = "ap-southeast-2"
environment      = "nonprod"
environment_code = "t"

# ALB and SSL Configuration
alb_scheme              = "internet-facing"
alb_target_port         = 80
alb_target_protocol     = "HTTP"
alb_health_check_path   = "/"
alb_ssl_certificate_arn = null # Use automatic certificate creation
alb_ssl_policy          = "ELBSecurityPolicy-TLS-1-2-2017-01"
enable_edge_alb         = false

# Route53 Configuration for automatic certificate creation
route53_public_hosted_zone_id          = "Z066215033CVC32B5C980"
route53_public_hosted_zone_record_name = "cda.non-prod.aws.calvarycare.org.au"


# ECS
## Task
task_cpu       = 256
task_memory    = 512
container_port = 80
desired_count  = 1
image_version  = "v1"

# Opensearch
instance_count = 1


albs = {
  fe-alb = {
    scheme                           = "internal"
    tier                             = "fe"
    iteration_number                 = "01"
    internal                         = true
    enable_cross_zone_load_balancing = true

    target_groups = {
      portal-fe = {
        port                 = 80
        protocol             = "HTTP"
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

      notes-fe = {
        port                 = 80
        protocol             = "HTTP"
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

      chat-fe = {
        port                 = 80
        protocol             = "HTTP"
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
      http_80 = {
        port     = 80
        protocol = "HTTP"
        default_actions = [{
          type = "fixed-response"
          fixed_response = {
            content_type = "text/plain"
            message_body = "404 - Domain/Host Not Found"
            status_code  = "404"
            }
          }]
        }
      }


    listener_rules = {
      portal-fe = {
        listener_key = "http_80"
        priority    = 10
        actions = [{
          type             = "forward"
          target_group_key = "portal-fe"
        }]
        conditions = [{
          host_header = {
            values = ["portal-fe*.*", "cally.*"]
            }
          }
        ]
      }
      notes-fe = {
        listener_key = "http_80"
        priority    = 20
        actions = [{
          type             = "forward"
          target_group_key = "notes-fe"
        }]
        conditions = [{
          host_header = {
              values = ["notes-fe*.*"]
            }
          }
        ]
      }
      chat-fe = {
        listener_key = "http_80"
        priority    = 30
        actions = [{
          type             = "forward"
          target_group_key = "chat-fe"
        }]
        conditions = [{
          host_header = {
            values = ["chat-fe*.*"]
            }
          }
        ]
      }
    }
  }

  be-alb = {
    scheme                           = "internal"
    tier                             = "be"
    iteration_number                 = "01"
    internal                         = true
    enable_cross_zone_load_balancing = true

    target_groups = {
      portal-be = {
        port                 = 80
        protocol             = "HTTP"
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

      notes-be = {
        port                 = 80
        protocol             = "HTTP"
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

      chat-be = {
        port                 = 80
        protocol             = "HTTP"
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
      http_80 = {
        port     = 80
        protocol = "HTTP"
        default_actions = [{
          type = "fixed-response"
          fixed_response = {
            content_type = "text/plain"
            message_body = "404 - Domain/Host Not Found"
            status_code  = "404"
            }
          }]
        }
      }


    listener_rules = {
      portal-be = {
        listener_key = "http_80"
        priority    = 10
        actions = [{
          type             = "forward"
          target_group_key = "portal-be"
        }]
        conditions = [{
          host_header = {
            values = ["portal-be*.*"]
            }
          }
        ]
      }
      notes-be = {
        listener_key = "http_80"
        priority    = 20
        actions = [{
          type             = "forward"
          target_group_key = "notes-be"
        }]
        conditions = [{
          host_header = {
              values = ["notes-be*.*"]
            }
          }
        ]
      }
      chat-be = {
        listener_key = "http_80"
        priority    = 30
        actions = [{
          type             = "forward"
          target_group_key = "chat-be"
        }]
        conditions = [{
          host_header = {
            values = ["chat-be*.*"]
            }
          }
        ]
      }
    }
  }
}

cda_ecs_clusters = {
  front-end = {
    enable_container_insights = true
    log_retention_days        = 365
    kms_key_alias             = "ecs-encryption"
  }
}

cda_task_definitions = {
  notes-fe = {
    component       = "notes-fe"
    task_cpu        = 1024
    task_memory     = 2048
    # container_image = "636603298779.dkr.ecr.ap-southeast-2.amazonaws.com/cda-non-prod/cda-portal-fe:latest"
    container_port  = 80
    # environment     = "t"
  }
  portal-fe = {
    component       = "portal-fe"
    task_cpu        = 1024
    task_memory     = 2048
    # container_image = "636603298779.dkr.ecr.ap-southeast-2.amazonaws.com/cda-non-prod/cda-portal-fe:latest"
    container_port  = 80
    # environment     = "t"
  }
  chat-fe = {
    component       = "chat-fe"
    task_cpu        = 1024
    task_memory     = 2048
    # container_image = "636603298779.dkr.ecr.ap-southeast-2.amazonaws.com/cda-non-prod/cda-portal-fe:latest"
    container_port  = 80
    # environment     = "t"
  }
}

cda_ecs_services = {
  notes-fe = {
    # component           = "notes-fe-01"
    # desired_count       = 1
    # cluster_name        = "cda-d-cluster"
    # task_definition_key = "portal-fe-t-task-01"
    # nlb_key             = "dev-prtl-fe"
    # target_group_key    = "dev-prtl-fe"
    container_name      = "portal-fe-t-task-01"
    container_port      = 80
    environment         = "t"
    private_subnet_ids            = [
      "subnet-0955fad783b1fa413"  # subnet-prv-digital-assistant-app-np-apse2-a # 10.246.42.0/24
     ]

    security_group_ids = [
      "sg-0123456789abcdef"
    ]
  }
  portal-fe = {
    component           = "portal-fe-01"
    desired_count       = 1
    cluster_name        = "cda-d-cluster"
    task_definition_key = "portal-fe-t-task-01"
    nlb_key             = "dev-prtl-fe"
    target_group_key    = "dev-prtl-fe"
    container_name      = "portal-fe-t-task-01"
    container_port      = 80
    environment         = "t"
    private_subnet_ids            = [
      "subnet-0955fad783b1fa413"  # subnet-prv-digital-assistant-app-np-apse2-a # 10.246.42.0/24
     ]

    security_group_ids = [
      "sg-0123456789abcdef"
    ]

  }
  chat-fe = {
    component           = "portal-fe-01"
    desired_count       = 1
    cluster_name        = "cda-d-cluster"
    task_definition_key = "portal-fe-t-task-01"
    nlb_key             = "dev-prtl-fe"
    target_group_key    = "dev-prtl-fe"
    container_name      = "portal-fe-t-task-01"
    container_port      = 80
    environment         = "t"
    private_subnet_ids            = [
      "subnet-0955fad783b1fa413"  # subnet-prv-digital-assistant-app-np-apse2-a # 10.246.42.0/24
     ]

    security_group_ids = [
      "sg-0123456789abcdef"
    ]
  }
}
