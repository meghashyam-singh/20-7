locals {
    common_name = "${var.project}_${var.environment}"
    subnet_id = split(",", data.aws_ssm_parameter.private_subnet_ids.value)
    sg_id = data.aws_ssm_parameter.backend_alb_sg_id.value
}