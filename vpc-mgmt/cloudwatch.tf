resource "aws_cloudwatch_log_group" "mgmt_vpc" {
  name              = "mgmt_vpc_flow_log_${var.region}"
  retention_in_days = 0
  skip_destroy      = false
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "api.${local.r53_acct_domain_itld}"
    "Ticket"         = var.ticket
  }))
  provider = aws.child-account
}

resource "aws_flow_log" "mgmt_vpc" {
  iam_role_arn             = "arn:aws:iam::${local.env_acct}:role/mgmt_vpc_flow_log"
  log_destination          = "arn:aws:logs:${var.region}:${local.env_acct}:log-group:mgmt_vpc_flow_log"
  log_destination_type     = "cloud-watch-logs"
  log_format               = "$${version} $${account-id} $${interface-id} $${srcaddr} $${dstaddr} $${srcport} $${dstport} $${protocol} $${packets} $${bytes} $${start} $${end} $${action} $${log-status} $${region} $${subnet-id} $${traffic-path} $${vpc-id} $${flow-direction}"
  max_aggregation_interval = 600
  tags = merge(local.tags, tomap({
    "Name"           = "mgmt_vpc_flow_log_${var.region}"
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "api.${local.r53_acct_domain_itld}"
    "Ticket"         = var.ticket
  }))
  traffic_type = "ALL"
  vpc_id       = data.aws_vpc.selected.id
  depends_on = [
    aws_cloudwatch_log_group.mgmt_vpc,
  ]
  provider = aws.child-account
}

resource "aws_iam_role" "mgmt_vpc" {

  assume_role_policy = jsonencode(
    {
      Statement = [
        {
          Action = "sts:AssumeRole"
          Effect = "Allow"
          Principal = {
            Service = "vpc-flow-logs.amazonaws.com"
          }
        },
      ]
      Version = "2012-10-17"
    }
  )
  force_detach_policies = false
  max_session_duration  = 3600
  name                  = "mgmt_vpc_flow_log_${var.region}"
  path                  = "/"
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "api.${local.r53_acct_domain_itld}"
    "Ticket"         = var.ticket
  }))

  provider = aws.child-account
}

resource "aws_iam_role_policy" "mgmt_vpc_inline_policy" {
  name = "mgmt_vpc_flow_log_role_inline_policy_${var.region}"
  role = aws_iam_role.mgmt_vpc.id
  policy = jsonencode(
    {
      Statement = [
        {
          Action = [
            "logs:PutLogEvents",
            "logs:DescribeLogStreams",
            "logs:DescribeLogGroups",
            "logs:CreateLogStream",
            "logs:CreateLogGroup",
          ]
          Effect   = "Allow"
          Resource = "*"
        },
      ]
      Version = "2012-10-17"
    }
  )
  depends_on = [
    aws_iam_role.mgmt_vpc,
  ]
}

resource "aws_iam_role_policy" "mgmt_vpc" {
  name = "mgmt_vpc_flow_log_${var.region}"
  policy = jsonencode(
    {
      Statement = [
        {
          Action = [
            "logs:PutLogEvents",
            "logs:DescribeLogStreams",
            "logs:DescribeLogGroups",
            "logs:CreateLogStream",
            "logs:CreateLogGroup",
          ]
          Effect   = "Allow"
          Resource = "*"
        },
      ]
      Version = "2012-10-17"
    }
  )
  role = aws_iam_role.mgmt_vpc.id
  depends_on = [
    aws_iam_role.mgmt_vpc,
  ]
  provider = aws.child-account
}


# ###########################
# # R53 Query Public Zone CloudWatch Loging

# # CloudWatch log resource policy to allow Route53 to write logs
# # to any log group under /aws/route53/*
# data "aws_iam_policy_document" "route53-query-logging-policy" {
#   statement {
#     actions = [
#       "logs:CreateLogStream",
#       "logs:PutLogEvents",
#     ]

#     resources = ["arn:aws:logs:*:*:log-group:/aws/route53/*"]

#     principals {
#       identifiers = ["route53.amazonaws.com"]
#       type        = "Service"
#     }
#   }
#   provider = aws.child-account
# }

# resource "aws_cloudwatch_log_resource_policy" "route53-query-logging-policy" {

#   policy_document = data.aws_iam_policy_document.route53-query-logging-policy.json
#   policy_name     = "route53-query-logging-policy"
#   provider        = aws.child-account
# }
