### AWS Account Environment Specific Variables
# Environment / OU Name
environment = "production"

# Tags
resource_tags = {
    Compliance   = "None"
    Project      = "Infrastructure"
    Source       = "https://github.com/sethrice/terraform-builds/tree/main/s3-terraform-state"
    Orchestrator = "Terraform"
    Organization = "RiceLabs"
    Team          = "DevSecOps"
    SlackChannel = "help-security"
    }