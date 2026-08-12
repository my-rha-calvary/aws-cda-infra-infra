data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

# Get the platform security group (parameterized by environment)
data "aws_security_group" "platform" {
  name = "plf-${var.environment_code}-platform-security-sg"
}

data "aws_ssm_parameter" "vpc_id" {
  name = "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/id"
}

data "aws_ssm_parameter" "prv_subnet_a_id" {
  name = "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-workloads-${var.environment}-${var.account_name}-apse2-a/id"
}

data "aws_ssm_parameter" "prv_subnet_b_id" {
  name = "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-workloads-${var.environment}-${var.account_name}-apse2-b/id"
}

data "aws_ssm_parameter" "prv_subnet_a_cidr" {
  name = "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-workloads-${var.environment}-${var.account_name}-apse2-a/cidr/ipv4"
}

data "aws_ssm_parameter" "prv_subnet_b_cidr" {
  name = "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-workloads-${var.environment}-${var.account_name}-apse2-b/cidr/ipv4"
}
