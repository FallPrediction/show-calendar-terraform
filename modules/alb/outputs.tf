output "alb_dns_name" {
  description = "Name of the alb."
  value       = aws_lb.app.dns_name
}
