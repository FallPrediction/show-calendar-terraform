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
