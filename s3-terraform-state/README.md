# terraform-builds/s3-terraform-state
## S3 bucket used for all Terraform State files

 DO NOT DESTROY (unless you've destroyed everything else first, and this is all that's left.)

 This module sets up the S3 bucket that is used to store the terraform state files for every terraform module run. This bucket is encrypted, and the folder structure is setup so that no two module runs conflict and overwrite one another.

You can use environmental variable files, _(like [sandbox-seth.tfvars](./environments/sandbox-seth.tfvars)_ for example), to ensure your terraform run uses the proper variables, relevant to the AWS account you are working in. Whatever this file is named, is what is called with the '-A' flag in the run-terraform command. So make sure they are the same, so it can find the file with the desired environmental variables.

---
## Usage

Build:

```bash
./run-terraform.sh -P aws -A sandbox-seth -E sandbox -R us-east-1 -M s3-terraform-state -T RL-001 -C refresh
```

Destroy:

```bash
./run-terraform.sh -P aws -A sandbox-seth -E sandbox -R us-east-1 -M s3-terraform-state -T RL-001 -C destroy
```
