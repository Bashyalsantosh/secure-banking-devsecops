resource "aws_kms_key" "foundation" {
  description = "CMK for non-production foundation resources"
  enable_key_rotation = true
  deletion_window_in_days = 30
  tags = { Name = "${var.name}-cmk" }
}
resource "aws_kms_alias" "foundation" {
  name = "alias/${var.name}"
  target_key_id = aws_kms_key.foundation.key_id
}
resource "aws_s3_bucket" "audit" {
  bucket_prefix = "${var.name}-audit-"
  force_destroy = false
}
resource "aws_s3_bucket_versioning" "audit" {
  bucket = aws_s3_bucket.audit.id
  versioning_configuration { status = "Enabled" }
}
resource "aws_s3_bucket_server_side_encryption_configuration" "audit" {
  bucket = aws_s3_bucket.audit.id
  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "aws:kms"
      kms_master_key_id = aws_kms_key.foundation.arn
    }
    bucket_key_enabled = true
  }
}
resource "aws_s3_bucket_public_access_block" "audit" {
  bucket = aws_s3_bucket.audit.id
  block_public_acls = true
  block_public_policy = true
  ignore_public_acls = true
  restrict_public_buckets = true
}