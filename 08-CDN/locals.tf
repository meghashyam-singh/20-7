locals {
    common_name = "${var.project}_${var.environment}"
    frontend_alb_dns_name = data.aws_ssm_parameter.frontend_alb_dns_name.value
    caching_disabled_id = data.aws_cloudfront_cache_policy.caching-disabled.id
    caching_optimized_id = data.aws_cloudfront_cache_policy.caching-optimized.id
    cert_arn = data.aws_ssm_parameter.cert_arn.value
}