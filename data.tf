data "aws_caller_identity" "current" {}
data "aws_region" "current" {}

data "aws_ssm_parameter" "vpc_id" {
  # name = "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/id"
  name = "/accelerator/network/vpc/Sandbox-Template/id"
}

data "aws_ssm_parameter" "app_subnet_a_id" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2//subnet-prv-${var.account_name}-app-np-apse2-a/id" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-prod-apse2-a/id"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-a/id"
}

data "aws_ssm_parameter" "app_subnet_b_id" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-np-apse2-b/id" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-prod-apse2-b/id"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-b/id"
}

data "aws_ssm_parameter" "app_subnet_c_id" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-np-apse2-c/id" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-prod-apse2-c/id"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-c/id"
}

data "aws_ssm_parameter" "app_subnet_a_cidr" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-np-apse2-a/cidr/ipv4" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-prod-apse2-a/cidr/ipv4"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-a/cidr/ipv4"
}

data "aws_ssm_parameter" "app_subnet_b_cidr" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-np-apse2-b/cidr/ipv4" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-prod-apse2-b/cidr/ipv4"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-b/cidr/ipv4"
}

data "aws_ssm_parameter" "app_subnet_c_cidr" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-np-apse2-c/cidr/ipv4" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-app-prod-apse2-c/cidr/ipv4"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-c/cidr/ipv4"
}

data "aws_ssm_parameter" "data_subnet_a_id" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2//subnet-prv-${var.account_name}-data-np-apse2-a/id" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-prod-apse2-a/id"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-a/id"
}

data "aws_ssm_parameter" "data_subnet_b_id" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-np-apse2-b/id" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-prod-apse2-b/id"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-b/id"
}

data "aws_ssm_parameter" "data_subnet_c_id" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-np-apse2-c/id" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-prod-apse2-c/id"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-c/id"
}

data "aws_ssm_parameter" "data_subnet_a_cidr" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-np-apse2-a/cidr/ipv4" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-prod-apse2-a/cidr/ipv4"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-a/cidr/ipv4"
}

data "aws_ssm_parameter" "data_subnet_b_cidr" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-np-apse2-b/cidr/ipv4" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-prod-apse2-b/cidr/ipv4"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-b/cidr/ipv4"
}

data "aws_ssm_parameter" "data_subnet_c_cidr" {
  # name = var.environment == "nonprod" ? "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-np-apse2-c/cidr/ipv4" : "/accelerator/network/vpc/vpc-s-infra-${var.environment}-apse2/subnet/subnet-prv-${var.account_name}-data-prod-apse2-c/cidr/ipv4"
  name = "/accelerator/network/vpc/Sandbox-Template/subnet/private-subnet-c/cidr/ipv4"
}
