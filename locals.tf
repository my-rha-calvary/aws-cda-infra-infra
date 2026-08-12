locals {
  vpc_id            = data.aws_ssm_parameter.vpc_id.value
  prv_subnet_a_cidr = data.aws_ssm_parameter.prv_subnet_a_cidr.value
  prv_subnet_b_cidr = data.aws_ssm_parameter.prv_subnet_b_cidr.value
  aws_region        = data.aws_region.current.region
}
