variable "acm_domain_name" {
  type = string
}

variable "host_zone_id" {
  type = string
}

# only lowercase alphanumeric characters and hyphens allowed
variable "frontend_revision_bucket" {
  default = "frontend-revision"
  type    = string
}

variable "aws_account_id" {
  type = string
}

variable "github_org" {
  type = string
}
