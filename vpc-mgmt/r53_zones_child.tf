########################
# R53 Child Zones, NS Records, and CloudWatch Lookup Query Logs
# module "route53" {
#   source  = "terraform-aws-modules/route53/aws"
#   version = "6.1.1"
#   name = var.name
#   depends_on = [
#     module.vpc
#   ]
# }

resource "aws_route53_zone" "mgmt_public_zone" {
#count = try(data.aws_route53_zone.check_4_mgmt_public_zone.zone_id, "") == "" ? 1: 0
  name = "mgmt.${local.acctdn}"
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "mgmt.${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
  depends_on = [
    module.vpc
  ]
  provider = aws.child-account
}
# resource "aws_cloudwatch_log_group" "aws_route53_mgmt_public_zone" {
#   name              = "/aws/route53/${aws_route53_zone.mgmt_public_zone.name}"
#   retention_in_days = 30
#   provider          = aws.child-account
# }
# resource "aws_route53_query_log" "mgmt_public_zone" {
#   depends_on               = [aws_cloudwatch_log_resource_policy.route53-query-logging-policy]
#   cloudwatch_log_group_arn = aws_cloudwatch_log_group.aws_route53_mgmt_public_zone.arn
#   zone_id                  = aws_route53_zone.mgmt_public_zone.zone_id
#   provider                 = aws.child-account
# }

resource "aws_route53_zone" "mgmt_private_zone" {
#  count = data.aws_route53_zone.check_4_mgmt_private_zone ? 0 : 1
  name = "mgmt.int-${local.acctdn}"
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "mgmt.int-${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
  vpc {
    vpc_id = module.vpc.vpc_id
  }
  depends_on = [
    module.vpc
  ]
  provider = aws.child-account
}

resource "aws_route53_zone" "acct_public_zone" {
  #count = data.aws_route53_zone.check_4_acct_public_zone ? 0 : 1
  name = local.acctdn
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_acct_domain
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
  depends_on = [
    module.vpc
  ]
  provider = aws.child-account
}
# resource "aws_cloudwatch_log_group" "aws_route53_acct_public_zone" {
#   name              = "/aws/route53/${aws_route53_zone.acct_public_zone.name}"
#   retention_in_days = 30
#   provider          = aws.child-account
# }
# resource "aws_route53_query_log" "acct_public_zone" {
#   depends_on               = [aws_cloudwatch_log_resource_policy.route53-query-logging-policy]
#   cloudwatch_log_group_arn = aws_cloudwatch_log_group.aws_route53_acct_public_zone.arn
#   zone_id                  = aws_route53_zone.acct_public_zone.zone_id
#   provider                 = aws.child-account
# }

resource "aws_route53_zone" "acct_private_zone" {
# count = data.aws_route53_zone.check_4_acct_private_zone ? 0 : 1
  name = "int-${local.acctdn}"
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "int-${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
  vpc {
    vpc_id = module.vpc.vpc_id
  }
  depends_on = [
    module.vpc
  ]
  provider = aws.child-account
}

resource "aws_route53_zone" "api_public_zone" {
  #count = data.aws_route53_zone.check_4_api_public_zone ? 0 : 1
  name = "api.${local.acctdn}"
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "api.${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
  depends_on = [
    module.vpc
  ]
  provider = aws.child-account
}
# resource "aws_cloudwatch_log_group" "aws_route53_api_public_zone" {
#   name              = "/aws/route53/${aws_route53_zone.api_public_zone.name}"
#   retention_in_days = 30
#   provider          = aws.child-account
# }
# resource "aws_route53_query_log" "api_public_zone" {
#   depends_on               = [aws_cloudwatch_log_resource_policy.route53-query-logging-policy]
#   cloudwatch_log_group_arn = aws_cloudwatch_log_group.aws_route53_api_public_zone.arn
#   zone_id                  = aws_route53_zone.api_public_zone.zone_id
#   provider                 = aws.child-account
# }

resource "aws_route53_zone" "api_private_zone" {
  #count = data.aws_route53_zone.check_4_api_private_zone ? 0 : 1
  name = "api.int-${local.acctdn}"
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "api.int-${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
  vpc {
    vpc_id = module.vpc.vpc_id
  }
  depends_on = [
    module.vpc
  ]
  provider = aws.child-account
}

resource "aws_route53_record" "mgmt_public_zone_ns" {
  #count = try(data.aws_route53_record.check_4_mgmt_public_zone_ns.record_id, "") == "" ? 1: 0
  zone_id  = aws_route53_zone.acct_public_zone.zone_id
  name     = "mgmt"
  type     = "NS"
  ttl      = "30"
  records  = aws_route53_zone.mgmt_public_zone.name_servers
  provider = aws.child-account
}

resource "aws_route53_record" "mgmt_private_zone_ns" {
  #count = try(data.aws_route53_record.check_4_mgmt_private_zone_ns.record_id, "") == "" ? 1: 0
  zone_id  = aws_route53_zone.acct_private_zone.zone_id
  name     = "mgmt"
  type     = "NS"
  ttl      = "30"
  records  = aws_route53_zone.mgmt_private_zone.name_servers
  provider = aws.child-account
}

resource "aws_route53_record" "api_public_zone_ns" {
  #count = try(data.aws_route53_record.check_4_api_public_zone_ns.record_id, "") == "" ? 1: 0
  zone_id  = aws_route53_zone.acct_public_zone.zone_id
  name     = "api"
  type     = "NS"
  ttl      = "30"
  records  = aws_route53_zone.api_public_zone.name_servers
  provider = aws.child-account
}

resource "aws_route53_record" "api_private_zone_ns" {
  #count = try(data.aws_route53_record.check_4_api_private_zone_ns.record_id, "") == "" ? 1: 0
  zone_id  = aws_route53_zone.acct_private_zone.zone_id
  name     = "api"
  type     = "NS"
  ttl      = "30"
  records  = aws_route53_zone.api_private_zone.name_servers
  provider = aws.child-account
}
