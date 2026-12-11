### s3 Backend location. Separate terraform.tfstate files per environment when possible.
terraform {
  required_version = ">= 1.10.0"
  backend "s3" {
    #bucket  = "terraform-state-123456789123"
    #key     = "terraform-builds/s3-terraform-state/terraform.tfstate"
    region  = "us-east-1"
    encrypt = "true"
    use_lockfile = true
    #  kms_key_id = "alias/terraform-state-key"
    # The kms_key_id is commented out here, only because the first time this runs, it creates the KMS terraform-state-key. If this were defined here on the first run, it'd hork on your shoes with an error that is confusing.
    # So instead we define it for later runs in the run-terraform script. With a check that looks for the key. If it exists, it injects the backend config variable and value into the init command. Making up for the commenting out of it here.
    # If it doesn't exist, then it runs with the normal init command all other modules use. That allows this to run, create the key, and be merry. All other modules should have this defined, and NOT commented out however.
  }
  required_providers {
    aws = {
      version = "6.75.0"
      source  = "hashicorp/aws"
    }
  }
}

provider "aws" {
  region = var.region
  alias  = "primary"
}

provider "aws" {
  region = var.replicant_region
  alias  = "replicant"
}

locals {
  tags                           = var.resource_tags
  bucket_name_acct               = "${var.bucket_name}-${var.environment_acct}"
  log_bucket_name_acct           = "s3-logging-bucket-${var.environment_acct}"
  replicant_log_bucket_name_acct = "s3-replicant-logging-bucket-${var.environment_acct}"
  replicant_bucket_name_acct     = "replicant-${local.bucket_name_acct}"
  bucket_name                    = var.bucket_name
  env_acct                       = var.environment_acct
  env                            = var.environment
  region                         = var.region
  replicant_region               = var.replicant_region
}

### S3 Bucket for terraform state files.
module "s3_bucket" {
  source  = "terraform-aws-modules/s3-bucket/aws"
  version = "5.18.0"
  providers = {
    aws = aws.primary
  }
  bucket = local.bucket_name_acct
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "false"
    "Is_Replicant"   = "false"
    "Region"         = local.region
    "Ticket"         = var.ticket
  }))

  #attach_policy = true
  #policy        = data.aws_iam_policy_document.account_bucket_policy.json

  attach_deny_insecure_transport_policy = true

  # Allow deletion of non-empty bucket
  force_destroy = false

  #control_object_ownership = true
  object_ownership = "ObjectWriter"
  #expected_bucket_owner    = data.aws_caller_identity.current.account_id
  versioning = {
    enabled    = true
    mfa_delete = null
  }
  logging = {
    target_bucket = module.s3_bucket_for_logs.s3_bucket_id
    target_prefix = "log/"
    target_object_key_format = {
      partitioned_prefix = {
        partition_date_source = "EventTime"
      }
    }
  }

  server_side_encryption_configuration = {
    rule = {
      bucket_key_enabled = false
      apply_server_side_encryption_by_default = {
        #  sse_algorithm = "AES256"
        kms_master_key_id = aws_kms_key.bucket_key.arn
        sse_algorithm     = "aws:kms"
      }
    }
  }
  depends_on = [
    aws_kms_key.bucket_key,
    aws_kms_alias.bucket_key,
  ]
}

resource "aws_kms_key" "bucket_key" {
  description             = "This key is used to encrypt ${local.bucket_name} bucket objects"
  deletion_window_in_days = 10
  enable_key_rotation     = true
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Is_Log_Target"  = "false"
    "Is_Replicant"   = "false"
    "Region"         = local.region
    "Ticket"         = var.ticket
  }))
  provider = aws.primary

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_kms_alias" "bucket_key" {
  name          = "alias/${local.bucket_name}-key"
  target_key_id = aws_kms_key.bucket_key.key_id
  depends_on = [
    aws_kms_key.bucket_key,
  ]
  provider = aws.primary
}

# resource "aws_iam_role" "account_bucket_role" {
#   assume_role_policy = <<EOF
# {
#   "Version": "2012-10-17",
#   "Statement": [
#     {
#       "Action": "sts:AssumeRole",
#       "Principal": {
#         "Service": "ec2.amazonaws.com"
#       },
#       "Effect": "Allow",
#       "Sid": ""
#     }
#   ]
# }
# EOF
# }

# resource "aws_s3_bucket_policy" "bucket_policy" {
#   bucket   = module.s3_bucket.s3_bucket_id
#   policy   = data.aws_iam_policy_document.bucket_policy.json
#   provider = aws.primary
# }


# resource "aws_s3_bucket_logging" "s3_logging_bucket" {
#   bucket        = module.s3_bucket.s3_bucket_id
#   target_bucket = data.aws_s3_bucket.s3_logging_bucket.id
#   target_prefix = "log/"
#   target_object_key_format {
#     partitioned_prefix {
#       partition_date_source = "EventTime"
#     }
#   }
#   depends_on = [
#     module.s3_bucket_for_logs
#   ]
#   provider = aws.primary
# }

resource "aws_iam_account_alias" "alias" {
  account_alias = "${var.account}-${local.env_acct}"
}
