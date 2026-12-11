variable "region" {
  default = "us-east-1"
}
variable "replicant_region" {
  default = "us-east-2"
}
variable "ticket" {
  # default = "RL-xxxx"
}
variable "bucket_name" {
  default = "terraform-state"
}

variable "account" {
  #  default = "sandbox-cyril-figgis"
}

variable "environment" {
  #  default = "cyril-figgis-sandbox-readonly"
}

variable "environment_acct" {
  #  default = "123456789123"
}

variable "resource_tags" {
  description = "Tags to set for all resources"
  type        = map(string)
  default = {
    #Account      = "123456789123",
    Compliance   = "None",
    Project      = "Infrastructure",
    Source       = "https://github.com/RiceLabs/terraform-builds/tree/main/s3-terraform-state",
    Orchestrator = "Terraform",
    Organization = "RiceLabs",
    Team          = "DevSecOps",
    SlackChannel = "help-devsecops"
  }
}
