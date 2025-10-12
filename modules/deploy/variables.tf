variable "backend_revision_bucket" {
  type = string
}

variable "aws_iam_role_deploy_name" {
  type = string
}

variable "aws_iam_role_deploy_arn" {
  type = string
}

variable "aws_account_id" {
  type = string
}

variable "github_org" {
  type = string
}

variable "github_repository" {
  type = string
}

variable "github_branch" {
  type = string
}

variable "frontend_revision_bucket" {
  default = "frontend-revision"
  type    = string
}
