# terraform-builds/r53-zone-ricelabs-local
## Route53 Zone - ricelabs.local
ricelabs.org the public one, was created automatically by AWS when registering the public domain. This module only covers the .local zone.

This sets up the Route53 DNS zone for the private zone, related to the public zone. But not resolveable publically.

The environmental variable files [ricelabs.tfvars](./environments/ricelabs.tfvars) is the only environment file to be used for this module. As this module only runs on a single root level account. No others. Its called with the '-A' flag in the run-terraform command. So make sure they are the same, so it can find the file with the desired environmental variables.

---
## Usage

Build:

```bash
./run-terraform.sh -P aws -A ricelabs -E root -R us-east-1 -M r53-zone-ricelabs-local -C refresh
```

Destroy:

```bash
./run-terraform.sh -P aws -A ricelabs -E root -R us-east-1 -M r53-zone-ricelabs-local -C destroy
```
