resource "aws_ssm_parameter" "backend_alb_arn" {
    name = "${local.common_name}_backend_alb_arn"
    type = "String"
    value = aws_alb.backend.arn
}

resource "aws_ssm_parameter" "backend_alb_listener_arn" {
    name = "${local.common_name}_backend_alb_listener_arn"
    type = "String"
    value = aws_alb_listener.backend.arn
}

resource "aws_ssm_parameter" "backend_alb_dns_name" {
    name = "${local.common_name}_backend_alb_dns_name"
    type = "String"
    value = aws_alb.backend.dns_name
}