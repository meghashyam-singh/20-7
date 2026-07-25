locals {
    common_name = "${var.project}_${var.environment}"
    subnet_id = split(",", data.aws_ssm_parameter.public_subnet_ids.value)
    sg_id = data.aws_ssm_parameter.frontend_alb_sg_id.value
    acm_cert = data.aws_ssm_parameter.acm_cert.value
}