locals {
    common_name = "${var.project}_${var.environment}"
    ami_id = data.aws_ami.ami_id.id
    itype = var.environment == "dev" ? "t3.micro" : "t3.medium"
    subnet_id = split(",", data.aws_ssm_parameter.public_subnet_ids.value)[0]
    sg_id = data.aws_ssm_parameter.bastion_sg_id.value
}