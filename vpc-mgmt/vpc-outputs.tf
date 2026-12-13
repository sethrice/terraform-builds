# VPC
output "VPC_ID" {
  description = "The ID of the VPC"
  value       = module.vpc.vpc_id
}

output "VPC_Name" {
  description = "The Name of the VPC"
  value       = module.vpc.name
}
output "x_CIDR" {
  value = local.cidr
}
output "x_CIDR_secondary_blocks" {
  value = local.secondary_cidr_blocks
}
output "x_public_subnets" {
  value = local.public_subnets
}
output "x_private_subnets" {
  value = local.private_subnets
}

# Subnets
output "Private_subnets" {
  description = "List of IDs of private subnets"
  value       = [module.vpc.private_subnets]
}

output "Public_subnets" {
  description = "List of IDs of public subnets"
  value       = [module.vpc.public_subnets]
}

# NAT gateways
output "Nat_public_ips" {
  description = "List of public Elastic IPs created for AWS NAT Gateway"
  value       = [module.vpc.nat_public_ips]
}

# Availablity Zones
output "Availability_Zones" {
  description = "List of availablity zones where subnets reside"
  value       = [local.azs]
}

# Region
output "Region" {
  description = "Region Resources are Deployed"
  value       = [var.region]
}

output "Account_Number" {
  value = local.env_acct
}

output "Account" {
  value = var.account
}

output "OU" {
  value = local.env
}

output "FQDN_dot_acct_name" {
  value = local.acctdn
}

output "FQDN_dot_acct_name_private" {
  value = aws_route53_zone.acct_private_zone.name
}
output "FQDN_dot_acct_name_public" {
  value = aws_route53_zone.acct_public_zone.name
}

output "FQDN_dot_mgmt_private" {
  value = aws_route53_zone.mgmt_private_zone.name
}
output "FQDN_dot_mgmt_public" {
  value = aws_route53_zone.mgmt_public_zone.name
}

output "FQDN_dot_api_name_private" {
  value = aws_route53_zone.api_private_zone.name
}
output "FQDN_dot_api_name_public" {
  value = aws_route53_zone.api_public_zone.name
}

output "NameServers_r53_acct_name_private" {
  value = aws_route53_zone.acct_private_zone.name_servers
}
output "NameServers_r53_acct_name_public" {
  value = aws_route53_zone.acct_public_zone.name_servers
}
