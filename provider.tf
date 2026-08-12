# Provider configuration for DA Infrastructure
terraform {
  required_version = "~> 1.10"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.9"
    }
  }
}

# Default provider for workload account
provider "aws" {
  region = var.aws_region
}

# NetworkEdge provider for ALB and related resources
provider "aws" {
  alias   = "networkedge"
  region  = var.aws_region
  profile = "networkedge"
}
