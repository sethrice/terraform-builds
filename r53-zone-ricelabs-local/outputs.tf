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

output "private_FQDN" {
  value = local.fqdn_itld
}