variable "acm_domain_name" {
  default = "cloudfront-terraform-test.fall-prediction.net"
  type    = string
}

variable "frontend_revision_bucket" {
  # only lowercase alphanumeric characters and hyphens allowed
  default = "frontend-revision-bucket"
  type    = string
}

variable "aws_acm_certificate_arn" {
  type = string
}
