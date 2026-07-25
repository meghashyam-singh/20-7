resource "aws_ssm_parameter" "acm_cert" {
    name = "${local.common_name}_acm_cert"
    type = "String"
    value = aws_acm_certificate_validation.roboshop.certificate_arn
}