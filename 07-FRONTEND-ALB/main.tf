resource "aws_alb" "frontend" {
    load_balancer_type = "application"
    name = "${var.project}-${var.environment}-frontend-alb"
    internal = false
    subnets = local.subnet_id
    security_groups = [ local.sg_id ]
}

resource "aws_alb_listener" "frontend" {
  load_balancer_arn = aws_alb.frontend.arn
  port              = "443"
  protocol          = "HTTPS"
  ssl_policy        = "ELBSecurityPolicy-TLS13-1-2-2021-06"
  certificate_arn   = local.acm_cert

  default_action {
    type             = "fixed-response"
    
    fixed_response {
      content_type = "text/plain"
      message_body = "HI FROM FRONTEND-ALB"
      status_code  = "200"
    }
  }
}