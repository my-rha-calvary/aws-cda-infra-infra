# ACM Certificate for Mirth ALB - using networkedge provider
module "certificate" {
  count  = var.enable_edge_alb ? 1 : 0
  source = "git::git@github.com:calvarycare/aws-tofu-module-acm.git?ref=v1.0.2"

  providers = {
    aws = aws.networkedge
  }

  certs = {
    automatic = {
      domain_name       = var.route53_public_hosted_zone_record_name
      validation_method = "automatic"
      zone_id           = var.route53_public_hosted_zone_id
    }
  }
}
