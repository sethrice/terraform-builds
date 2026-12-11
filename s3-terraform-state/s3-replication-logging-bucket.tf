### S3 Bucket replication bucket logs, because we can't have the replication bucket in the same region,
### and can't log replication bucket activity cross region.
module "s3_bucket_for_replication_logs" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.18.0"
  providers = {
    aws = aws.replicant
  }
  bucket = local.replicant_log_bucket_name_acct
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "true"
    "Is_Replicant"   = "false"
    "Region"         = local.replicant_region
    "Ticket"         = var.ticket
  }))

  # Allow deletion of non-empty bucket
  force_destroy            = true
  control_object_ownership = true
  object_ownership         = "ObjectWriter"
  #attach_elb_log_delivery_policy = true # Required for ALB logs
  #attach_lb_log_delivery_policy  = true # Required for ALB/NLB logs
  versioning = {
    enabled    = true
    mfa_delete = null
  }

  server_side_encryption_configuration = {
    rule = {
      bucket_key_enabled = false
      apply_server_side_encryption_by_default = {
        #  sse_algorithm = "AES256"
        kms_master_key_id = aws_kms_key.s3_replicant_logging_bucket_key.arn
        sse_algorithm     = "aws:kms"
      }
    }
  }
  depends_on = [
    aws_kms_key.s3_replicant_logging_bucket_key,
    aws_kms_alias.s3_replicant_logging_bucket_key,
    module.s3_bucket_replicant
  ]
}

# resource "aws_s3_bucket_acl" "s3_replication_logging_bucket" {
#   bucket = local.replicant_log_bucket_name_acct
#   acl    = "log-delivery-write"
#   depends_on = [
#     module.s3_bucket_for_replication_logs,
#   ]
#   provider = aws.replicant
# }

resource "aws_kms_key" "s3_replicant_logging_bucket_key" {
  description             = "This key is used to encrypt s3-replicant-logging-bucket bucket objects"
  deletion_window_in_days = 10
  enable_key_rotation     = true
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "true"
    "Region"         = local.replicant_region
    "Ticket"         = var.ticket
  }))
  provider = aws.replicant

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_kms_alias" "s3_replicant_logging_bucket_key" {
  name          = "alias/s3-replicant-logging-bucket-key"
  target_key_id = aws_kms_key.s3_replicant_logging_bucket_key.key_id
  depends_on = [
    aws_kms_key.s3_replicant_logging_bucket_key,
  ]
  provider = aws.replicant
}

resource "aws_s3_object" "replicant_logs" {
  bucket = local.replicant_log_bucket_name_acct
  acl    = "private"
  key    = "log/"
  source = "/dev/null"
  depends_on = [
    aws_kms_key.s3_replicant_logging_bucket_key,
    aws_kms_alias.s3_replicant_logging_bucket_key,
    module.s3_bucket_for_replication_logs,
  ]
  provider = aws.replicant
}
