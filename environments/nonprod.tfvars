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
    internal                         = true
    enable_cross_zone_load_balancing = true

    target_groups = {
      fe-portal = {
        port                 = 80
        protocol             = "TCP"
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
        protocol             = "TCP"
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
        protocol             = "TCP"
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
        default_actions = {
          default_action = {
            type = "fixed-response"
            fixed_response = {
              content_type = "text/plain"
              message_body = "404 - Domain/Host Not Found"
              status_code  = "404"
            }
          }
        }
      }
    }

    listener_rules = {
      portal_rule = {
        listner_key = "tcp_80"
        priority    = 1
        actions = {
          type             = "forward"
          target_group_key = "fe-portal"
        }
        conditions = {
          condition = {
            host_pattern = {
              values = ["portal-fe*"]
            }
          }
        }
      }
      notes_portal = {
        listner_key = "tcp_80"
        priority    = 1
        actions = {
          type             = "forward"
          target_group_key = "fe-notes"
        }
        conditions = {
          condition = {
            host_pattern = {
              values = ["notes-fe*"]
            }
          }
        }
      }
      chat_rule = {
        listner_key = "tcp_80"
        priority    = 1
        actions = {
          type             = "forward"
          target_group_key = "fe-chat"
        }
        conditions = {
          condition = {
            host_pattern = {
              values = ["chat-fe*"]
            }
          }
        }
      }
    }
  }
}
