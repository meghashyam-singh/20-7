resource "aws_ssm_parameter" "frontend_alb_arn" {
    name = "${local.common_name}_frontend_alb_arn"
    type = "String"
    value = aws_alb.frontend.arn
}

resource "aws_ssm_parameter" "frontend_alb_listener_arn" {
    name = "${local.common_name}_frontend_alb_listener_arn"
    type = "String"
    value = aws_alb_listener.frontend.arn
}

resource "aws_ssm_parameter" "frontend_alb_dns_name" {
    name = "${local.common_name}_frontend_alb_dns_name"
    type = "String"
    value = aws_alb.frontend.dns_name
}