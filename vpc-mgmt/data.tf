# External DNS Zone
data "aws_route53_zone" "selected" {
  name         = local.acctdn
  private_zone = false
  depends_on = [
    module.vpc,
    aws_route53_zone.mgmt_private_zone,
    aws_route53_zone.mgmt_public_zone
  ]
  provider = aws.child-account
}

# Internal DNS Zone
data "aws_route53_zone" "int_selected" {
  name         = "int-${local.acctdn}"
  private_zone = true
  depends_on = [
    module.vpc,
    aws_route53_zone.mgmt_private_zone,
    aws_route53_zone.mgmt_public_zone
  ]
  provider = aws.child-account
}

data "aws_caller_identity" "parent-account" {
  provider = aws.parent-account
}
data "aws_caller_identity" "child-account" {
  provider = aws.child-account
}

# # Get AWS Account OU
# data "aws_organizations_organization" "org" {}

# output "AWS_OU" {
#   value = data.aws_organizations_organization.org.id
# }

# # Check for R53 Zones & NS Server Records
# data "aws_route53_zone" "check_4_mgmt_public_zone" {
#   name         = "mgmt.${local.acctdn}"
#   private_zone = false
#   depends_on = [
#     module.vpc
#   ]
#   provider = aws.child-account
# }

# data "aws_route53_zone" "check_4_mgmt_private_zone" {
#   name         = "mgmt.int-${local.acctdn}"
#   private_zone = true
#   depends_on = [
#     module.vpc
#   ]
#   provider = aws.child-account
# }

# data "aws_route53_zone" "check_4_acct_public_zone" {
#   name         = local.acctdn
#   private_zone = false
#   depends_on = [
#     module.vpc
#   ]
#   provider = aws.child-account
# }

# data "aws_route53_zone" "check_4_acct_private_zone" {
#   name         = "int-${local.acctdn}"
#   private_zone = true
#   depends_on = [
#     module.vpc
#   ]
#   provider = aws.child-account
# }

# data "aws_route53_zone" "check_4_api_public_zone" {
#   name         = "api.${local.acctdn}"
#   private_zone = false
#   depends_on = [
#     module.vpc
#   ]
#   provider = aws.child-account
# }

# data "aws_route53_zone" "check_4_api_private_zone" {
#   name         = "api.int-${local.acctdn}"
#   private_zone = true
#   depends_on = [
#     module.vpc
#   ]
#   provider = aws.child-account
# }

## Check for NS Records
# data "aws_route53_record" "check_4_mgmt_public_zone_ns" {
#   zone_id = data.aws_route53_zone.check_4_mgmt_public_zone.zone_id
#   name_regex     = "^mgmt"
#   type     = "NS"
#   provider = aws.child-account
# }

# data "aws_route53_record" "check_4_mgmt_private_zone_ns" {
#   zone_id = data.aws_route53_zone.check_4_mgmt_private_zone.zone_id
#   name_regex     = "^mgmt"
#   type     = "NS"
#   provider = aws.child-account
# }

# data "aws_route53_record" "check_4_acct_public_zone_ns" {
#   zone_id = data.aws_route53_zone.check_4_acct_public_zone.zone_id
#   name     = local.acctdn
#   type     = "NS"
#   provider = aws.child-account
# }

# data "aws_route53_record" "check_4_acct_private_zone_ns" {
#   zone_id = data.aws_route53_zone.check_4_acct_private_zone.zone_id
#   name     = "int-${local.acctdn}"
#   type     = "NS"
#   provider = aws.child-account
# }

# data "aws_route53_record" "check_4_api_public_zone_ns" {
#   zone_id = data.aws_route53_zone.check_4_api_public_zone.zone_id
#   name_regex     = "^api"
#   type     = "NS"
#   provider = aws.child-account
# }

# data "aws_route53_record" "check_4_api_private_zone_ns" {
#   zone_id = data.aws_route53_zone.check_4_api_private_zone.zone_id
#   name     = "api.int-${local.acctdn}"
#   type     = "NS"
#   provider = aws.child-account
# }
