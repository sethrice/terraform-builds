variable "region" {
  #default = "us-east-1"
}

variable "ticket" {
  # default = "RL-xxxx"
}

variable "name" {
  #description = "Name to be used on all the resources as identifier"
  type    = string
  default = "mgmt"
}

# Route53 Account Zone Name
variable "r53_acct_name" {
  default = "rl"
}

# Route53 Domain Public
variable "r53_domain" {
  default = "ricelabs.org"
}

# Route53 Domain Internal
variable "r53_domain_itld" {
  default = "ricelabs.local"
}

# Route53 Domain Short
variable "r53_domain_short" {
  default = "cyril-figgis"
}

variable "account" {
  #  default = "cyril-figgis"
}

variable "environment" {
  #  default = "sandbox"
}

variable "environment_acct" {
  #  default = "123456789123"
}

variable "parent_account" {
  default = "ricelabs"
}
variable "resource_tags" {
  description = "Tags to set for all resources"
  type        = map(string)
  default = {
    Compliance   = "None",
    Project      = "AWS-Management-VPC",
    Source       = "https://github.com/sethrice/terraform-builds/tree/main/vpc-mgmt",
    Orchestrator = "Terraform",
    Organization = "RiceLabs",
    Team         = "SecDevOps",
    SlackChannel = "ask-secdevops",
  }
}
