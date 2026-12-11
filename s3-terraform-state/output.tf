output "acct_number" {
  value = var.environment_acct
}
output "bucket_name_acct_string" {
  value = local.bucket_name_acct
}

output "log_bucket_name_info" {
  value = data.aws_s3_bucket.s3_logging_bucket.bucket
}
output "replicant_bucket_name_info" {
  value = data.aws_s3_bucket.s3_replicant_bucket.bucket
}
output "replicant_log_bucket_name_info" {
  value = data.aws_s3_bucket.s3_replicant_logging_bucket.bucket
}
