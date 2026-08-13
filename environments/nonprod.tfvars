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
      fe-portal = {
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

      fe-notes = {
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

      fe-chat = {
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
      fe_portal = {
        listener_key = "http_80"
        priority    = 10
        actions = [{
          type             = "forward"
          target_group_key = "fe-portal"
        }]
        conditions = [{
          host_header = {
            values = ["portal-fe*.*", "cally.*"]
            }
          }
        ]
      }
      fe_notes = {
        listener_key = "http_80"
        priority    = 20
        actions = [{
          type             = "forward"
          target_group_key = "fe-notes"
        }]
        conditions = [{
          host_header = {
              values = ["notes-fe*.*"]
            }
          }
        ]
      }
      fe_chat = {
        listener_key = "http_80"
        priority    = 30
        actions = [{
          type             = "forward"
          target_group_key = "fe-chat"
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
      be-portal = {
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

      be-notes = {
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

      be-chat = {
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
      be_portal = {
        listener_key = "http_80"
        priority    = 10
        actions = [{
          type             = "forward"
          target_group_key = "be-portal"
        }]
        conditions = [{
          host_header = {
            values = ["portal-be*.*"]
            }
          }
        ]
      }
      be_notes = {
        listener_key = "http_80"
        priority    = 20
        actions = [{
          type             = "forward"
          target_group_key = "be-notes"
        }]
        conditions = [{
          host_header = {
              values = ["notes-be*.*"]
            }
          }
        ]
      }
      be_chat = {
        listener_key = "http_80"
        priority    = 30
        actions = [{
          type             = "forward"
          target_group_key = "be-chat"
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
