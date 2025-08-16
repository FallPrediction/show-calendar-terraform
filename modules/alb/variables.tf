variable "public_subnet_ids" {
  type = list(string)
}

variable "vpc_id" {
  type       = string
}

variable "public_security_group_id" {
  type       = string
}

variable "ec2_ids" {
  type = list(string)
}

variable "acm_domain_name" {
  type    = string
}

variable "host_zone_id" {
  type    = string
}

variable "cloudfront_custom_header" {
  type    = string
}
