locals {
    common_name = "${var.project}_${var.environment}"
    ami_id = data.aws_ami.ami_id.id
    itype = var.environment == "dev" ? "t3.micro" : "t3.medium"
    subnet_id = split(",", data.aws_ssm_parameter.private_subnet_ids.value)[0]
    sg_id = data.aws_ssm_parameter.catalogue_sg_id.value
    vpc_id = data.aws_ssm_parameter.vpc_id.value
    backend_alb_listener_arn = data.aws_ssm_parameter.backend_alb_listener_arn.value
}