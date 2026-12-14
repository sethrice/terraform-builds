terraform {
  required_version = ">= 1.12.0"
  backend "s3" {
    #    bucket  = "terraform-state-123456789123"
    #    key     = "terraform-builds/vpc-mgmt/terraform.tfstate"
    region  = "us-east-1"
    encrypt = "true"
    use_lockfile = true
  }
  required_providers {
    aws = {
      version = ">= 6.8.0"
      source  = "hashicorp/aws"
    }
  }
}

# Account where the VPC will be created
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
  tags     = var.resource_tags
  env_acct = var.environment_acct
  env      = var.environment
  vpc_name = "${var.name}-${var.region}"
  azs      = formatlist("${var.region}%s", "${var.azs[var.region]}")
  cidr     = "${var.first_octet[var.region]}.${var.second_octet[var.environment]}.${var.public_third_octet[var.region]}.0/${var.primary_cidr_block[var.region]}"
  secondary_cidr_blocks = [
    "${var.first_octet[var.region]}.${var.second_octet[var.environment]}.${var.public_third_octet[var.region]}.0/${var.secondary_cidr_block[var.region]}",
    "${var.first_octet[var.region]}.${var.second_octet[var.environment]}.${var.private_third_octet[var.region]}.0/${var.secondary_cidr_block[var.region]}"
  ]
  public_subnets          = formatlist("%s.%s.%s", "${var.first_octet[var.region]}", "${var.second_octet[var.environment]}", "${var.public_subnets[var.region]}")
  private_subnets         = formatlist("%s.%s.%s", "${var.first_octet[var.region]}", "${var.second_octet[var.environment]}", "${var.private_subnets[var.region]}")
  r53_domain              = var.r53_domain
  r53_domain_itld         = var.r53_domain_itld
  r53_full_domain         = "${var.r53_domain_short}.${var.r53_acct_name}.${var.environment}.${local.r53_domain}"
  r53_full_domain_itld    = "${var.r53_domain_short}.${var.r53_acct_name}.${var.environment}.${local.r53_domain_itld}"
  fqdn_dot                = "${var.r53_domain_short}.${var.r53_acct_name}.${var.environment}.${local.r53_domain}."
  fqdn_dot_itld           = "${var.r53_domain_short}.${var.r53_acct_name}.${var.environment}.${local.r53_domain_itld}."
  r53_parent_domain       = "${var.environment}.${local.r53_domain}"
  r53_parent_domain_itld  = "${var.environment}.${local.r53_domain_itld}"
  parentdn                = "${var.environment}.${local.r53_domain}."
  parentdn_itld           = "${var.environment}.${local.r53_domain_itld}."
  r53_acct_domain         = "${var.r53_acct_name}.${var.environment}.${local.r53_domain}"
  r53_acct_domain_itld    = "${var.r53_acct_name}.${var.environment}.${local.r53_domain_itld}"
  acctdn                  = "${var.r53_acct_name}.${var.environment}.${local.r53_domain}."
  acctdn_itld             = "${var.r53_acct_name}.${var.environment}.${local.r53_domain_itld}."
  # Network ACLs located in vpc-acls.tf
  # Security Groups located in vpc-security-groups.tf
}

####### VPCs #######
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"
  name    = "${local.vpc_name}-VPC"
  tags = merge(local.tags, tomap({
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain
    "Ticket"         = var.ticket
    "Region"         = var.region
  }))
  cidr = local.cidr
  #secondary_cidr_blocks = local.secondary_cidr_blocks
  azs             = local.azs
  public_subnets  = local.public_subnets
  private_subnets = local.private_subnets

  enable_nat_gateway               = var.enable_nat_gateway
  single_nat_gateway               = var.single_nat_gateway
  one_nat_gateway_per_az           = var.one_nat_gateway_per_az
  enable_vpn_gateway               = var.enable_vpn_gateway
  enable_dhcp_options              = var.enable_dhcp_options
  dhcp_options_domain_name         = "${var.region}.compute.internal"
  dhcp_options_domain_name_servers = ["AmazonProvidedDNS"]
  enable_dns_hostnames             = var.enable_dns_hostnames
  enable_dns_support               = var.enable_dns_support

  manage_default_route_table = true
  default_route_table_tags = merge(local.tags, tomap({
    "Name"           = "${local.vpc_name}-VPC-Default-RT"
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain
    "Ticket"         = var.ticket
    "Region"         = var.region
  }))

  public_dedicated_network_acl = false
  # #  public_inbound_acl_rules     = concat(local.network_acls["default_inbound"], local.network_acls["public_inbound"])
  # #  public_outbound_acl_rules    = concat(local.network_acls["default_outbound"], local.network_acls["public_outbound"])
  # public_inbound_acl_rules  = local.network_acls["public_inbound"]
  # public_outbound_acl_rules = local.network_acls["public_outbound"]
  # public_acl_tags = merge(local.tags, tomap({
  #   "Name"           = "${local.vpc_name}-VPC-Public-ACL"
  #   "Account_Number" = local.env_acct
  #   "Account"        = var.account
  #   "Environment"    = local.env
  #   "Domain"         = local.r53_full_domain
  # }))

  private_dedicated_network_acl = false
  # #  private_inbound_acl_rules     = concat(local.network_acls["default_inbound"], local.network_acls["private_inbound"])
  # #  private_outbound_acl_rules    = concat(local.network_acls["default_outbound"], local.network_acls["private_outbound"])
  # private_inbound_acl_rules  = local.network_acls["private_inbound"]
  # private_outbound_acl_rules = local.network_acls["private_outbound"]
  # private_acl_tags = merge(local.tags, tomap({
  #   "Name"           = "${local.vpc_name}-VPC-Private-ACL"
  #   "Account_Number" = local.env_acct
  #   "Account"        = var.account
  #   "Environment"    = local.env
  #   "Domain"         = local.r53_full_domain
  #   "Region"         = var.region
  # }))

  manage_default_network_acl  = true
  default_network_acl_ingress = local.network_acls["default_network_acl_ingress"]
  default_network_acl_egress  = local.network_acls["default_network_acl_egress"]
  default_network_acl_tags = merge(local.tags, tomap({
    "Name"           = "${local.vpc_name}-VPC-Default-ACL"
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain
    "Ticket"         = var.ticket
    "Region"         = var.region
  }))

  manage_default_security_group  = true
  default_security_group_ingress = local.vpc_security_groups["ingress_with_cidr_blocks"]
  default_security_group_egress  = local.vpc_security_groups["egress_with_cidr_blocks"]
  default_security_group_tags = merge(local.tags, tomap({
    "Name"           = "${local.vpc_name}-VPC-Default-SG"
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = local.r53_full_domain
    "Ticket"         = var.ticket
    "Region"         = var.region
  }))

}
