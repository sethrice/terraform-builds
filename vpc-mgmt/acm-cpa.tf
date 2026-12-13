# # "int-${local.r53_acct_domain}"

# ##########################

# # resource "aws_acmpca_certificate" "example" {
# #   certificate_authority_arn   = aws_acmpca_certificate_authority.example.arn
# #   certificate_signing_request = tls_cert_request.csr.cert_request_pem
# #   signing_algorithm           = "SHA256WITHRSA"
# #   validity {
# #     type  = "YEARS"
# #     value = 1
# #   }
# # }

# # resource "aws_acmpca_certificate_authority" "example" {
# #   private_certificate_configuration {
# #     key_algorithm     = "RSA_4096"
# #     signing_algorithm = "SHA512WITHRSA"

# #     subject {
# #       common_name = "int-${local.r53_acct_domain}"
# #       country             = "US"
# #       organization        = var.resource_tags["Organization"]
# #       organizational_unit = var.resource_tags["Team"]
# #     }
# #   }

# #   permanent_deletion_time_in_days = 7
# # }

# # resource "tls_private_key" "key" {
# #   algorithm = "RSA"
# # }

# # resource "tls_cert_request" "csr" {
# #   key_algorithm   = "RSA"
# #   private_key_pem = tls_private_key.key.private_key_pem

# #   subject {
# #     common_name = "example"
# #   }
# # }

# ##########################

# resource "aws_acmpca_certificate_authority_certificate" "root" {
#   certificate_authority_arn = aws_acmpca_certificate_authority.root.arn

#   certificate       = aws_acmpca_certificate.root.certificate
#   certificate_chain = aws_acmpca_certificate.root.certificate_chain
# }

# resource "aws_acmpca_certificate" "root" {
#   certificate_authority_arn   = aws_acmpca_certificate_authority.root.arn
#   certificate_signing_request = aws_acmpca_certificate_authority.root.certificate_signing_request
#   signing_algorithm           = "SHA512WITHRSA"

#   template_arn = "arn:${data.aws_partition.current.partition}:acm-pca:::template/RootCACertificate/V1"

#   validity {
#     type  = "YEARS"
#     value = 1
#   }
# }

# resource "aws_acmpca_certificate_authority" "root" {
#   type = "ROOT"

#   certificate_authority_configuration {
#     key_algorithm     = "RSA_4096"
#     signing_algorithm = "SHA512WITHRSA"

#     subject {
#       common_name         = "int-${local.r53_acct_domain}"
#       country             = "US"
#       organization        = var.resource_tags["Organization"]
#       organizational_unit = var.resource_tags["Team"]
#     }
#   }
#   tags = merge(local.tags, tomap({
#     "Account_Number" = local.env_acct
#     "Account"        = var.account
#     "Environment"    = local.env
#     "Domain"         = "int-${local.r53_acct_domain}"
#     "Common_Name"    = "int-${local.r53_acct_domain}"
#     "Ticket"         = var.ticket
#   }))
# }

# data "aws_partition" "current" {}

# ################################

# resource "aws_acmpca_certificate_authority_certificate" "subordinate_mgmt" {
#   certificate_authority_arn = aws_acmpca_certificate_authority.subordinate_mgmt.arn

#   certificate       = aws_acmpca_certificate.subordinate_mgmt.certificate
#   certificate_chain = aws_acmpca_certificate.subordinate_mgmt.certificate_chain
# }

# resource "aws_acmpca_certificate" "subordinate_mgmt" {
#   certificate_authority_arn   = aws_acmpca_certificate_authority.root.arn
#   certificate_signing_request = aws_acmpca_certificate_authority.subordinate_mgmt.certificate_signing_request
#   signing_algorithm           = "SHA512WITHRSA"

#   template_arn = "arn:${data.aws_partition.current.partition}:acm-pca:::template/SubordinateCACertificate_PathLen0/V1"

#   validity {
#     type  = "MONTHS"
#     value = 9
#   }
# }

# resource "aws_acmpca_certificate_authority" "subordinate_mgmt" {
#   type = "SUBORDINATE"

#   certificate_authority_configuration {
#     key_algorithm     = "RSA_2048"
#     signing_algorithm = "SHA512WITHRSA"

#     subject {
#       common_name         = "mgmt.int-${local.r53_acct_domain}"
#       country             = "US"
#       organization        = var.resource_tags["Organization"]
#       organizational_unit = var.resource_tags["Team"]
#     }
#   }
#   tags = merge(local.tags, tomap({
#     "Account_Number" = local.env_acct
#     "Account"        = var.account
#     "Environment"    = local.env
#     "Domain"         = "mgmt.int-${local.r53_acct_domain}"
#     "Common_Name"    = "mgmt.int-${local.r53_acct_domain}"
#     "Ticket"         = var.ticket
#   }))
# }

# ##########################

# resource "aws_acmpca_permission" "root" {
#   certificate_authority_arn = aws_acmpca_certificate_authority.root.arn
#   actions                   = ["IssueCertificate", "GetCertificate", "ListPermissions"]
#   principal                 = "acm.amazonaws.com"
# }

# resource "aws_acmpca_permission" "subordinate_mgmt" {
#   certificate_authority_arn = aws_acmpca_certificate_authority.subordinate_mgmt.arn
#   actions                   = ["IssueCertificate", "GetCertificate", "ListPermissions"]
#   principal                 = "acm.amazonaws.com"
# }

# ##########################

# data "aws_caller_identity" "current" {}

# resource "aws_acmpca_policy" "root" {
#   resource_arn = aws_acmpca_certificate_authority.root.arn
#   policy       = <<EOF
# {
#    "Version":"2012-10-17",
#    "Statement":[
#       {
#          "Sid":"1",
#          "Effect":"Allow",
#          "Principal":{
#             "AWS":"${data.aws_caller_identity.current.account_id}"
#          },
#          "Action":[
#             "acm-pca:DescribeCertificateAuthority",
#             "acm-pca:GetCertificate",
#             "acm-pca:GetCertificateAuthorityCertificate",
#             "acm-pca:ListPermissions",
#             "acm-pca:ListTags"
#          ],
#          "Resource":"${aws_acmpca_certificate_authority.root.arn}"
#       },
#       {
#          "Sid":"1",
#          "Effect":"Allow",
#          "Principal":{
#             "AWS":"${data.aws_caller_identity.current.account_id}"
#          },
#          "Action":[
#             "acm-pca:IssueCertificate"
#          ],
#          "Resource":"${aws_acmpca_certificate_authority.root.arn}",
#          "Condition":{
#             "StringEquals":{
#                "acm-pca:TemplateArn":"arn:aws:acm-pca:::template/EndEntityCertificate/V1"
#             }
#          }
#       }
#    ]
# }
# EOF
# }

# resource "aws_ssm_parameter" "certificate_authority_root_arn" {
#   name  = "certificate_authority_root_arn"
#   type  = "String"
#   value = aws_acmpca_certificate_authority.root.arn
#   tags = merge(local.tags, tomap({
#     "Account_Number" = local.env_acct
#     "Account"        = var.account
#     "Environment"    = local.env
#     "Domain"         = "int-${local.r53_acct_domain}"
#     "Common_Name"    = "int-${local.r53_acct_domain}"
#     "Ticket"         = var.ticket
#   }))
# }

# resource "aws_ssm_parameter" "certificate_authority_subordinate_mgmt_arn" {
#   name  = "certificate_authority_subordinate_mgmt_arn"
#   type  = "String"
#   value = aws_acmpca_certificate_authority.subordinate_mgmt.arn
#   tags = merge(local.tags, tomap({
#     "Account_Number" = local.env_acct
#     "Account"        = var.account
#     "Environment"    = local.env
#     "Domain"         = "mgmt.int-${local.r53_acct_domain}"
#     "Common_Name"    = "mgmt.int-${local.r53_acct_domain}"
#     "Ticket"         = var.ticket
#   }))
# }

# ##########################

# # data "aws_acmpca_certificate" "example" {
# #   arn                       = "arn:aws:acm-pca:${var.region}:${local.env_acct}:certificate-authority/12345678-1234-1234-1234-${local.env_acct}/certificate/1234b4a0d73e2056789bdbe77d5b1a23"
# #   certificate_authority_arn = "arn:aws:acm-pca:${var.region}:${local.env_acct}:certificate-authority/12345678-1234-1234-1234-${local.env_acct}"
# # }

# # data "aws_acmpca_certificate_authority" "example" {
# #   arn = "arn:aws:acm-pca:${var.region}:${local.env_acct}:certificate-authority/12345678-1234-1234-1234-${local.env_acct}"
# # }
#
