# VPC
# output "vpc_id" {
#   description = "The ID of the VPC"
#   value       = data.aws_vpc.vpcid.id
# }

# output "vpc_name" {
#   description = "The Name of the VPC"
#   value       = data.aws_vpc.vpcid.name
# }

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

output "FQDN" {
  value = local.fqdn
}

output "Internal-FQDN" {
  value = "int-${local.fqdn}"
}

output "NameServers" {
  value = aws_route53_zone.public_zone.name_servers
}
