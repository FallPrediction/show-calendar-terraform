variable "acm_domain_name" {
  type    = string
}

variable "host_zone_id" {
  type = string
}

# only lowercase alphanumeric characters and hyphens allowed
variable "frontend_revision_bucket" {
  default = "frontend-revision"
  type    = string
}

variable "public_key" {
  type      = string
  sensitive = true
}

# only lowercase alphanumeric characters and hyphens allowed
variable "backend_revision_bucket" {
  type = string
}

# only lowercase alphanumeric characters and hyphens allowed
variable "app_media_bucket" {
  type = string
}

variable "db_password" {
  type = string
  sensitive = true
}

variable "cloudfront_custom_header" {
  type    = string
}
