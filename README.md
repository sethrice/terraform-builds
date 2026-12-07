# Repo: terraform-builds
This repo contains Terraform code to build infrastructure and resources for AWS. As well as tooling, and links to make it easier for development.

---
### **Prerequsites for programatic AWS CLI access**
Setting up [Programatic AWS CLI](/docs/AWS-CLI-Prereq.md) access.

---
## **The run-terraform Script**
### What's [run-terraform](/docs/run-terraform.md)?
It's pretty cool, click the link above to find out.

---

## **What to run first**

1. Authenticate to the AWS account via CLI as explained in the [Programatic AWS CLI](/docs/AWS-CLI-Prereq.md) instructions.
2. Run the [s3-terraform-state](/s3-terraform-state/README.md) module to create the terraform state bucket.
3. Run the [vpc-mgmt](/vpc-mgmt/README.md) module to create a management VPC to connect things to.

You should now have all the boiler plate resources needed to run any other module, releveant to your account.

## AWS Module Readme filess
* [ec2-instance-DFIR-Kali](/ec2-instance-DFIR-Kali/README.md)
* [ec2-instance-MGMT-ubuntu-desktop-20-04](/ec2-instance-MGMT-ubuntu-desktop-20-04/README.md)
* [s3-terraform-state](/s3-terraform-state/README.md)
* [vpc-mgmt](/vpc-mgmt/README.md)


This list was generated using the following command, from the terraform-builds root directory.
```bash
for i in $(find . -type d -depth 1 -not -path '*.git' -not -path '*docs' | awk -F '/' '{print $NF}' | sort) ; do echo "* [$i](/$i/README.md)" ; done
```

* [Other Oneliners and Trix for parsing things](/docs/trix.md)
