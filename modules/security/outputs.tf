output "kms_key_arn" { value = aws_kms_key.foundation.arn }
output "audit_bucket_name" { value = aws_s3_bucket.audit.bucket }