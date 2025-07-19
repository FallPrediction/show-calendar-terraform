variable "public_key" {
  type      = string
  sensitive = true
}

variable "backend_revision_bucket" {
  type = string
}

variable "app_media_bucket" {
  type = string
}
