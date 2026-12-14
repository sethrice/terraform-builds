variable "region" {
  #default = "us-east-1"
}
variable "ticket" {
  # default = "rl-xxxx"
}
################################################
## Note: Domain compiled by the following...
## <subdomain>.<sld>.<tld>
################################################
# Route53 Top-Level Domain Public
variable "tld" {
  default = "org"
}
# Route53 Top-Level Domain Internal
variable "itld" {
  default = "local"
}

# Route53 Second-Level Domain
variable "sld" {
  default = "ricelabs"
}
# Route53 Subdomain
variable "subdomain" {
  default = "sandbox"
}
######################

variable "dummy_vpc_name" {
  default = "dummy-zone_sandbox-ricelabs-local"
}

variable "dummy_vpc_cidr" {
  default = "172.2.0.0/28"
}

variable "parent_account" {
  #  default = "ricelabs"
}

variable "account" {
  #  default = "ricelabs"
}

variable "environment" {
  #  default = "root"
}

variable "environment_acct" {
  #  default = "123456789123"
}

variable "resource_tags" {
  description = "Tags to set for all resources"
  type        = map(string)
  default = {
    Compliance   = "None",
    Project      = "root-R53-Zone",
    Source       = "https://github.com/sethrice/terraform-builds/tree/main/r53-zone-root-ricelabs-org",
    Orchestrator = "Terraform",
    Organization = "RiceLabs",
    Team         = "SecDevOps",
    SlackChannel = "ask-secdevops"
  }
}
