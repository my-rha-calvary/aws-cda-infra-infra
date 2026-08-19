locals {
  vpc_id           = data.aws_ssm_parameter.vpc_id.value
  app_subnet_a_id  = data.aws_ssm_parameter.app_subnet_a_id.value
  app_subnet_b_id  = data.aws_ssm_parameter.app_subnet_b_id.value
  app_subnet_c_id  = data.aws_ssm_parameter.app_subnet_c_id.value
  data_subnet_a_id = data.aws_ssm_parameter.data_subnet_a_id.value
  data_subnet_b_id = data.aws_ssm_parameter.data_subnet_b_id.value
  data_subnet_c_id = data.aws_ssm_parameter.data_subnet_c_id.value
  aws_region       = data.aws_region.current.region
}
