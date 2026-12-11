### S3 Bucket for Cross Regional Replication.
module "s3_bucket_replicant" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.18.0"
  providers = {
    aws = aws.replicant
  }
  bucket = local.replicant_bucket_name_acct
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "false"
    "Is_Replicant"   = "true"
    "Region"         = local.replicant_region
    "Ticket"         = var.ticket
  }))

  # Allow deletion of non-empty bucket
  force_destroy = true

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true

  versioning = {
    enabled    = true
    mfa_delete = null
  }

  server_side_encryption_configuration = {
    rule = {
      bucket_key_enabled = false
      apply_server_side_encryption_by_default = {
        #  sse_algorithm = "AES256"
        kms_master_key_id = aws_kms_key.s3_replicant_bucket_key.arn
        sse_algorithm     = "aws:kms"
      }
    }
  }

  depends_on = [
    aws_kms_key.s3_replicant_bucket_key,
    aws_kms_alias.s3_replicant_bucket_key
  ]
}

resource "aws_kms_key" "s3_replicant_bucket_key" {
  description             = "This key is used to encrypt ${local.bucket_name} Replicant bucket objects"
  deletion_window_in_days = 10
  enable_key_rotation     = true
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "false"
    "Is_Replicant"   = "true"
    "Region"         = local.replicant_region
    "Ticket"         = var.ticket
  }))
  provider = aws.replicant

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_kms_alias" "s3_replicant_bucket_key" {
  name          = "alias/${local.bucket_name}-replicant-key"
  target_key_id = aws_kms_key.s3_replicant_bucket_key.key_id
  depends_on = [
    aws_kms_key.bucket_key,
    aws_kms_key.s3_replicant_bucket_key
  ]
  provider = aws.replicant
}

resource "aws_s3_bucket_logging" "s3_replicant_logging_bucket" {
  bucket        = module.s3_bucket_replicant.s3_bucket_id
  target_bucket = data.aws_s3_bucket.s3_replicant_logging_bucket.id
  target_prefix = "log/"
  target_object_key_format {
    partitioned_prefix {
      partition_date_source = "EventTime"
    }
  }
  depends_on = [
    module.s3_bucket_for_logs,
    module.s3_bucket_replicant,
    module.s3_bucket_for_replication_logs,
    aws_kms_key.s3_replicant_bucket_key,
    aws_kms_key.s3_replicant_logging_bucket_key,
    aws_kms_alias.s3_replicant_logging_bucket_key,
  ]
  provider = aws.replicant
}

# Replication IAM Role and Policy for Source Bucket Access by Replicant bucket.

