### S3 Bucket for terraform state files.
module "s3_bucket_for_logs" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.18.0"
  providers = {
    aws = aws.primary
  }
  bucket = local.log_bucket_name_acct
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "true"
    "Is_Replicant"   = "false"
    "Ticket"         = var.ticket
  }))

  # Allow deletion of non-empty bucket
  force_destroy = true

  #acl = "log-delivery-write"

  # Optional but recommended for new S3 buckets
  object_ownership = "ObjectWriter"

  attach_policy = true
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Sid    = "S3ServerAccessLogsPolicy",
        Effect = "Allow",
        Principal = {
          Service = "logging.s3.amazonaws.com"
        },
        Action   = "s3:PutObject",
        Resource = "arn:aws:s3:::${local.log_bucket_name_acct}/*",
        Condition = {
          StringEquals = {
            "aws:SourceAccount" = data.aws_caller_identity.current.account_id
          }
        }
      }
    ]
  })

  # attach_elb_log_delivery_policy             = true # Required for ALB logs
  # attach_lb_log_delivery_policy              = true # Required for ALB/NLB logs
  # attach_access_log_delivery_policy          = true
  attach_deny_insecure_transport_policy = true
  # attach_require_latest_tls_policy           = true
  # attach_waf_log_delivery_policy             = true
  # access_log_delivery_policy_source_accounts = [data.aws_caller_identity.current.account_id]
  versioning = {
    enabled    = true
    mfa_delete = null
  }

  server_side_encryption_configuration = {
    rule = {
      bucket_key_enabled = false
      apply_server_side_encryption_by_default = {
        #  sse_algorithm = "AES256"
        kms_master_key_id = aws_kms_key.s3_logging_bucket_key.arn
        sse_algorithm     = "aws:kms"
      }
    }
  }
  depends_on = [
    aws_kms_key.s3_logging_bucket_key,
    aws_kms_alias.s3_logging_bucket_key
  ]
}

# resource "aws_s3_bucket_acl" "s3_logging_bucket" {
#   bucket = local.log_bucket_name_acct
#   acl    = "log-delivery-write"
#   depends_on = [
#     module.s3_bucket_for_logs,
#   ]
#   provider = aws.primary
# }

resource "aws_kms_key" "s3_logging_bucket_key" {
  description             = "This key is used to encrypt s3-logging-bucket bucket objects"
  deletion_window_in_days = 10
  enable_key_rotation     = true
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "true"
    "Ticket"         = var.ticket
  }))
  provider = aws.primary

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_kms_alias" "s3_logging_bucket_key" {
  name          = "alias/s3-logging-bucket-key"
  target_key_id = aws_kms_key.s3_logging_bucket_key.key_id
  depends_on = [
    aws_kms_key.s3_logging_bucket_key,
  ]
  provider = aws.primary
}

# Create "logs/" directory in bucket on creation.
resource "aws_s3_object" "logs" {
  bucket = local.log_bucket_name_acct
  acl    = "private"
  key    = "log/"
  source = "/dev/null"
  depends_on = [
    aws_kms_key.s3_logging_bucket_key,
    aws_kms_alias.s3_logging_bucket_key,
    module.s3_bucket_for_logs,
  ]
  provider = aws.primary
}
