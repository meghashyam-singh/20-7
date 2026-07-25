data "aws_ssm_parameter" "frontend_alb_dns_name" {
    name = "${local.common_name}_frontend_alb_dns_name"
}

data "aws_cloudfront_cache_policy" "caching-disabled" {
    name = "Managed-CachingDisabled"
}

data "aws_cloudfront_cache_policy" "caching-optimized" {
    name = "Managed-CachingOptimized"
}

data "aws_ssm_parameter" "cert_arn" {
    name = "${local.common_name}_acm_cert"
}