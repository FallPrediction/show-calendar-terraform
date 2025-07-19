resource "aws_s3_bucket" "backend_revision_bucket" {
  bucket        = var.backend_revision_bucket
  force_destroy = true
}

resource "aws_s3_bucket_versioning" "backend_revision_bucket_versioning" {
  bucket = aws_s3_bucket.backend_revision_bucket.id
  versioning_configuration {
    status = "Enabled"
  }
}
