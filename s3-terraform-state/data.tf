data "aws_s3_bucket" "s3_bucket" {
  bucket     = local.bucket_name_acct
  provider   = aws.primary
  depends_on = [
    module.s3_bucket
    ]
}
data "aws_s3_bucket" "s3_logging_bucket" {
  bucket     = local.log_bucket_name_acct
  provider   = aws.primary
  depends_on = [
    module.s3_bucket_for_logs
    ]
}
data "aws_s3_bucket" "s3_replicant_bucket" {
  bucket   = local.replicant_bucket_name_acct
  provider = aws.replicant
  depends_on = [
    module.s3_bucket_replicant
  ]
}
data "aws_s3_bucket" "s3_replicant_logging_bucket" {
  bucket   = local.replicant_log_bucket_name_acct
  provider = aws.replicant
  depends_on = [
    module.s3_bucket_for_replication_logs
  ]
}

data "aws_caller_identity" "current" {
  provider = aws.primary
}

# data "aws_iam_policy_document" "bucket_policy" {
#   statement {
#     sid = "RoleAccessRW"
#     actions = [
#       "s3:ListBucket",
#       "s3:GetObject",
#       "s3:PutObject",
#       "s3:DeleteObject",
#       "s3:GetBucketLocation",
#     ]
#     resources = [
#       "arn:aws:s3:::${local.bucket_name_acct}/*",
#       "arn:aws:s3:::${local.bucket_name_acct}"
#     ]
#     principals {
#       type = "AWS"
#       identifiers = [
#         "arn:aws:iam::${local.env_acct}:role/s3_rw_terraform_state",
#       ]
#     }
#   }
# }

# data "aws_iam_policy_document" "account_bucket_policy" {
#   statement {
#     principals {
#       type        = "AWS"
#       identifiers = [aws_iam_role.account_bucket_role.arn]
#     }

#     actions = [
#       "s3:ListBucket",
#     ]

#     resources = [
#       "arn:aws:s3:::${local.bucket_name_acct}"
#     ]
#   }
# }
