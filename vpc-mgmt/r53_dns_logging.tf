# Create a CloudWatch log group for DNS query logs
resource "aws_cloudwatch_log_group" "dns_query_logs_mgmt_vpc" {
  name              = "/aws/route53resolver/mgmt-vpc-dns-query-logs_${var.region}"
  retention_in_days = 30 # Adjust retention period as needed
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "mgmt.${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
}

# Create a Route53 Resolver query logging config
resource "aws_route53_resolver_query_log_config" "mgmt_vpc" {
  name            = "mgmt-vpc-dns-query-logging_${var.region}"
  destination_arn = aws_cloudwatch_log_group.dns_query_logs_mgmt_vpc.arn
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "mgmt.${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = "Global"
  }))
}

# Associate the query logging config with the VPC
resource "aws_route53_resolver_query_log_config_association" "mgmt_vpc" {
  resolver_query_log_config_id = aws_route53_resolver_query_log_config.mgmt_vpc.id
  resource_id                  = data.aws_vpc.selected.id
}

# IAM role for Route53 Resolver to write logs to CloudWatch
resource "aws_iam_role" "route53_resolver_logging" {
  name = "mgmt-vpc-r53-resolver-logging-role_${var.region}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "route53resolver.amazonaws.com"
        }
      }
    ]
  })
}

# IAM policy to allow Route53 Resolver to write logs
resource "aws_iam_role_policy" "route53_resolver_logging" {
  name = "mgmt-vpc-r53-resolver-logging-policy_${var.region}"
  role = aws_iam_role.route53_resolver_logging.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Effect   = "Allow"
        Resource = "${aws_cloudwatch_log_group.dns_query_logs_mgmt_vpc.arn}:*"
      }
    ]
  })
}
