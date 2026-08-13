# Application Load Balancer for Digital Assistant - Network Edge Account (using networkedge provider)
# Network Load Balancer for Digital Assistant - Workload Account (using workload provider)

locals {
  # Certificate ARN - use provided one or created one
  certificate_arn = var.alb_ssl_certificate_arn != null ? var.alb_ssl_certificate_arn : (length(module.certificate) > 0 ? module.certificate[0].automatic_dns_validation_records["automatic"].arn : null)
  fe_alb_dns = {
    for k, alb in module.fe-alb : k => alb
    if strcontains(alb.load_balancer_dns_name, "fe") # return the dns name for FrontEnd ALB
  }
}

# Application Load Balancer for Digital Assistant - Network Edge Account (using networkedge provider)
module "edge_alb" {
  count  = var.enable_edge_alb ? 1 : 0
  source = "git::git@github.com:calvarycare/aws-tofu-module-alb.git?ref=v1.1.0"
  providers = {
    aws = aws.networkedge
  }

  app_name           = var.app_name
  environment        = var.environment
  environment_code   = var.environment_code
  vpc_id             = var.alb_vpc_id
  subnet_ids         = var.alb_subnet_ids
  security_group_ids = var.enable_edge_alb ? module.security_groups_edge_alb.security_group_ids["edge_alb"] : []

  # ALB configuration
  load_balancer_type = "application"
  scheme             = var.alb_scheme

  # Listeners - HTTPS only
  listeners = {
    "https" = {
      port            = 443
      protocol        = "HTTPS"
      certificate_arn = local.certificate_arn
      ssl_policy      = var.alb_ssl_policy

      default_actions = [
        {
          type = "redirect"
          redirect = {
            host        = local.fe_alb_dns # this should be the url output of the workload ALB
            port        = "80"
            protocol    = "HTTP"
            status_code = "HTTP_301"
          }
        }
      ]
    }
  }

  # Enable deletion protection for production
  enable_deletion_protection = var.environment == "prod"
  common_tags                = module.standard_tags_security_networkedge.tags
  # Explicit dependency on certificate module when it's created
  depends_on = [module.certificate]
}

# Route53 CNAME record to point domain to ALB
resource "aws_route53_record" "alb" {
  count = var.enable_edge_alb && var.route53_public_hosted_zone_id != null && var.route53_public_hosted_zone_record_name != null ? 1 : 0

  provider = aws.networkedge

  name    = var.route53_public_hosted_zone_record_name
  type    = "CNAME"
  zone_id = var.route53_public_hosted_zone_id
  ttl     = 300
  records = [module.edge_alb[0].load_balancer_dns_name]
}
