resource "aws_cloudfront_distribution" "alb_distribution" {
  origin {
    domain_name = local.frontend_alb_dns_name
    origin_id   = local.frontend_alb_dns_name

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only" # or match-viewer
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  enabled             = true

  aliases = ["${var.domain_name}"]

  default_cache_behavior {
    allowed_methods  = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = local.frontend_alb_dns_name
    viewer_protocol_policy = "redirect-to-https"
    cache_policy_id = local.caching_disabled_id
  }

  # Cache behavior with precedence 0
  ordered_cache_behavior {
    path_pattern     = "/content/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD", "OPTIONS"]
    target_origin_id = local.frontend_alb_dns_name
    viewer_protocol_policy = "redirect-to-https"
    cache_policy_id = local.caching_optimized_id
  }

  # Cache behavior with precedence 1
  ordered_cache_behavior {
    path_pattern     = "/images/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD", "OPTIONS"]
    target_origin_id = local.frontend_alb_dns_name
    viewer_protocol_policy = "redirect-to-https"
    cache_policy_id = local.caching_optimized_id
  }

  # Cache behavior with precedence 2
  ordered_cache_behavior {
    path_pattern     = "/media/*"
    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD", "OPTIONS"]
    target_origin_id = local.frontend_alb_dns_name
    viewer_protocol_policy = "redirect-to-https"
    cache_policy_id = local.caching_optimized_id
  }

  price_class = "PriceClass_200"

  restrictions {
    geo_restriction {
      restriction_type = "whitelist"
      locations        = ["US", "CA", "GB", "IN"]
    }
  }

  tags = {
    Environment = "${var.environment}"
  }

  viewer_certificate {
    acm_certificate_arn = local.cert_arn
    ssl_support_method  = "sni-only"
  }
}



# Create Route53 records for the CloudFront distribution aliases

resource "aws_route53_record" "cloudfront" {
  for_each = aws_cloudfront_distribution.alb_distribution.aliases
  zone_id  = var.zone_id
  name     = each.value
  type     = "A"

  alias {
    name                   = aws_cloudfront_distribution.alb_distribution.domain_name
    zone_id                = aws_cloudfront_distribution.alb_distribution.hosted_zone_id
    evaluate_target_health = false
  }
}