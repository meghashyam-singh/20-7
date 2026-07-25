resource "aws_alb" "backend" {
    load_balancer_type = "application"
    name = "${var.project}-${var.environment}-backend-alb"
    internal = true
    subnets = local.subnet_id
    security_groups = [ local.sg_id ]
}

resource "aws_alb_listener" "backend" {
  load_balancer_arn = aws_alb.backend.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "fixed-response"
    
    fixed_response {
      content_type = "text/plain"
      message_body = "HI FROM BACKEND-ALB"
      status_code  = "200"
    }
  }
}