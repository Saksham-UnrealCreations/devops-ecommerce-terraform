output "tfstate_bucket_name" {
  value = aws_s3_bucket.tfstate.bucket
}

output "kms_key_arn" {
  value = var.enable_kms ? aws_kms_key.tfstate[0].arn : null
}