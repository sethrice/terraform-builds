### AWS Account Environment Specific Variables

# Region
#region = "us-east-1"

# Availability Zones in Region referenced above
#azs = {
#   us-east-1 = ["b","a","c"]
#   }

# Name used as a Resource Identifier
name = "mgmt"

# Route53 Account Zone Name
r53_acct_name = "cyril"

################################################
## Note: Domain compiled by the following...
## <r53_domain_short>.<environment>.<r53_domain>
################################################
# Route53 Domain Public
r53_domain = "ricelabs.org"
# Route53 Domain Internal
r53_domain_itld = "ricelabs.local"

# Environment / OU Name
environment = "sandbox"

# Route53 Domain Short Name
r53_domain_short = "mgmt"
######################

public_third_octet = {
    us-east-1 = "6",
    us-east-2 = "8",
    us-west-2 = "10",
  }

private_third_octet = {
    us-east-1 = "7",
    us-east-2 = "9",
    us-west-2 = "11",
  }
public_subnets = {
    us-east-1 = ["6.0/26", "6.64/26", "6.128/26"],
    us-east-2 = ["8.0/26", "8.64/26", "8.128/26"],
    us-west-2 = ["10.0/26", "10.64/26", "10.128/26"],
  }

private_subnets = {
    us-east-1 = ["7.0/26", "7.64/26", "7.128/26"],
    us-east-2 = ["9.0/26", "9.64/26", "9.128/26"],
    us-west-2 = ["11.0/26", "11.64/26", "11.128/26"],
  }

primary_cidr_block = {
    us-east-1 = "23",
    us-east-2 = "23",
    us-west-2 = "23",
  }
secondary_cidr_block = {
    us-east-1 = "24",
    us-east-2 = "24",
    us-west-2 = "24",
}

# Tags
resource_tags = {
        Compliance   = "None"
        Project      = "AWS-Management-VPC"
        Source       = "https://github.com/sethrice/terraform-builds/tree/main/vpc-mgmt"
        Orchestrator = "Terraform"
        Organization = "RiceLabs"
        Team         = "SecDevOps"
        SlackChannel = "ask-secdevops"
    }

transit_gateway_parent = true #(default:true) All Management VPCs are TGW Parents for their own account. But also sometimes other child aws accounts as well.
transit_gateway_child = false #(default:false) not all Management VPCs are TGW children. They have to have a parent TGW they are peered with in another parent AWS account.
transit_gateway_parent_acct = "sandbox-seth"