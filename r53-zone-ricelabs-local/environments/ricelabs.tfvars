### AWS Account Environment Specific Variables

################################################
## Note: Domain compiled by the following...
## <subdomain>.<sld>.<tld>
################################################
# Route53 Top-Level Domain Public
tld = "org"
# Route53 Top-Level Domain Internal
itld = "local"

# Route53 Second-Level Domain
sld = "ricelabs"

# Route53 Subdomain
#subdomain = "datascience"
######################

parent_account = "ricelabs"

# Tags
resource_tags = {
        Compliance   = "None"
        Project      = "root-Multi-org-R53-Internal-Zone"
        Source       = "https://github.com/sethrice/terraform-builds/tree/main/r53-zone-ricelabs-local"
        Orchestrator = "Terraform"
        Organization = "RiceLabs"
        Team         = "SecDevOps"
        SlackChannel = "ask-secdevops"
    }