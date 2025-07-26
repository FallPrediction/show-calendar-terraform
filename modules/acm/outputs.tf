output "aws_acm_certificate_arn" {
  description = "Arn of the ACM certificate"
  value       = aws_acm_certificate.app.arn
}
