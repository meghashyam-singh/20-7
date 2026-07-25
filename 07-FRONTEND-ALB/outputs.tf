output "frontend_alb_arn" {
    value = aws_alb.frontend.arn
}

output "frontend_alb_dns_name" {
    value = aws_alb.frontend.dns_name
}

output "frontend_alb_listener_arn" {
    value = aws_alb_listener.frontend.arn
}