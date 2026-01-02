variable "aws_account_id" {
  type = string
}

variable "github_org" {
  type = string
}

variable "frontend_revision_bucket" {
  default = "frontend-revision"
  type    = string
}
