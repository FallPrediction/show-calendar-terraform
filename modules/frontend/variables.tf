variable "acm_domain_name" {
  default = "cloudfront-terraform-test.fall-prediction.net"
  type    = string
}

variable "host_zone_id" {
  type    = string
}

variable "frontend_revision_bucket" {
  # only lowercase alphanumeric characters and hyphens allowed
  default = "frontend-revision-bucket"
  type    = string
}

variable "ec2_public_IPv4_DNS" {
  type    = string
}

variable "aws_acm_certificate_arn" {
  type    = string
}
