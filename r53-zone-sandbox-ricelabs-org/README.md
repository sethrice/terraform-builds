# terraform-builds/r53-zone-sandbox-ricelabs-org
## Route53 Zone - sandbox.ricelabs.org & sandbox.ricelabs.local

This sets up the Route53 DNS zone for the subdomain above. Allowing us to also create NS records to point to other environments, so sub-sub domains can be resolved.

The environmental variable files [ricelabs.tfvars](./environments/ricelabs.tfvars) is the only environment file to be used for this module. As this module only runs on a single root level account. No others. Its called with the '-A' flag in the run-terraform command. So make sure they are the same, so it can find the file with the desired environmental variables.

---
## Usage

Build:

```bash
./run-terraform.sh -P aws -A ricelabs -E root -R us-east-1 -M 53-zone-sandbox-ricelabs-org -C refresh
```

Destroy:

```bash
./run-terraform.sh -P aws -A ricelabs -E root -R us-east-1 -M 53-zone-sandbox-ricelabs-org -C destroy
``` 