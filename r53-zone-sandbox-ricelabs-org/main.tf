terraform {
  required_version = ">= 1.0.11"
  backend "s3" {
    #    bucket  = "terraform-state-123456789123"
    #    key     = "terraform-builds/r53-zone-sandbox-ricelabs-org/terraform.tfstate"
    region  = "us-east-1"
    encrypt = "true"
    use_lockfile = true
  }
  required_providers {
    aws = {
      version = ">= 3.63"
      source  = "hashicorp/aws"
    }
  }
}

# Account where the Zone will be created
provider "aws" {
  profile = var.account
  region  = var.region
  alias   = "child-account"
}

# Account where the root level R53 stuffs live
provider "aws" {
  profile = var.parent_account
  region  = var.region
  alias   = "parent-account"
}

locals {
  tags                  = var.resource_tags
  env_acct              = var.environment_acct
  env                   = var.environment
  r53_domain            = "${var.sld}.${var.tld}"
  r53_domain_itld       = "${var.sld}.${var.itld}"
  r53_full_domain       = "${var.subdomain}.${local.r53_domain}"
  r53_full_domain_itld  = "${var.subdomain}.${local.r53_domain_itld}"
  fqdn                  = "${local.r53_full_domain}."
  fqdn_itld             = "${local.r53_full_domain_itld}."
}

resource "aws_route53_zone" "public_zone" {
  name = local.fqdn
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain
  }))
}

resource "aws_route53_zone" "private_zone" {
  name = local.fqdn_itld
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain_itld
  }))
  vpc {
    vpc_id = data.aws_vpc.dummy_vpcid.id
  }
  provider = aws.child-account
}

# Add Name Server records for subdomain to second-level domain zone
resource "aws_route53_record" "public_zone_ns" {
  zone_id = data.aws_route53_zone.selected_parent_public.zone_id
  name    = local.fqdn
  type    = "NS"
  ttl     = "30"
  records = aws_route53_zone.public_zone.name_servers
  depends_on = [
    resource.aws_route53_zone.public_zone
  ]
  provider = aws.parent-account
}

resource "aws_route53_record" "private_zone_ns" {
  zone_id = data.aws_route53_zone.selected_parent_private.zone_id
  name    = local.fqdn_itld
  type    = "NS"
  ttl     = "30"
  records = aws_route53_zone.private_zone.name_servers
  depends_on = [
    resource.aws_route53_zone.private_zone
  ]
  provider = aws.parent-account
}

# ==========================================
# Dummy VPC so we can make a private zone via terraform.
# It's stupid, but if we lock it down like crazy, then it should be fine.
# =========================================
resource "aws_vpc" "dummy" {
  cidr_block           = var.dummy_vpc_cidr
  enable_dns_hostnames = true
  enable_dns_support   = true
  tags = merge(local.tags, tomap({
    "Name"           = var.dummy_vpc_name
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain_itld
  }))
  provider = aws.child-account
}

resource "aws_default_network_acl" "dummy_block_all" {
  default_network_acl_id = aws_vpc.dummy.default_network_acl_id

  # Omitting ingress and egress blocks removes the default allow-all rules,
  # leaving only AWS's implicit deny-all rule for both inbound and outbound traffic.

  tags = merge(local.tags, tomap({
    "Name"           = "${var.dummy_vpc_name}-default-block-all-nacl"
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain_itld
  }))
  provider = aws.child-account
}