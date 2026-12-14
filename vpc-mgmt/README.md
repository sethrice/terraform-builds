# terraform-builds/vpc-mgmt
## Complete Management VPC

This module sets up a management VPC, with 3 public, and 3 private subnets. A single NAT Gateway in each availability zone. Public and Private DNS Zones in Route53. All resources are tagged as much as possible. Tagging should be done automatically, for all resources where tagging is possible.

You can use environmental variable files, _(like [sandbox-seth.tfvars](./environments/sandbox-seth.tfvars)_ for example), to ensure your terraform run uses the proper variables, relevant to the AWS account you are working in. Whatever this file is named, is what is called with the '-A' flag in the run-terraform command. So make sure they are the same, so it can find the file with the desired environmental variables.

---
## Usage

Build:

```bash
./run-terraform.sh -P aws -A sandbox-seth -E sandbox -R us-east-1 -M vpc-mgmt -T RL-0001 -C refresh
```

Destroy:

```bash
./run-terraform.sh -P aws -A sandbox-seth -E sandbox -R us-east-1 -M vpc-mgmt -T RL-0001 -C destroy
```
