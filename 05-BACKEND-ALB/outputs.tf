output "backend_alb_arn" {
    value = aws_alb.backend.arn
}

output "backend_alb_dns_name" {
    value = aws_alb.backend.dns_name
}

output "backend_alb_listener_arn" {
    value = aws_lb_listener.backend.arn
}