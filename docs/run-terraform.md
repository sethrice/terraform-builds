[back](/README.md)
# **run-terraform**

```bash
./run-terraform -P <provider> -A <account> -E <environment> -R <region> -M <terraform-module> -T <ticket> -C <command>
```

## **What's this?**
run-terraform is a bash script that allows an engineer to easily test their terraform code without having to manually type all the terraform commands, and variables in the CLI. It takes away some of the human mistakes that we can make by adding checks to the process, which we couldn't have outside of a CI/CD pipeline.

This script can help you gain confidence in your code, because it allows you to use the same exact code in production, that passed your tests in dev. By using the environment flag to toggle where the build lands.

It does all this with only a single command from you. So if you want to rerun terraform, you only need to hit the up arrow on the CLI, and hit enter.

### **Do I have to use this?**
Absolutly not, and nobody would judge you to your face if you didn't, probably. Really it's just for you, whilst testing code from your laptop. However, in a pinch, you could probably add it to a single step for building something using a CI/CD pipeline. Typically the functions of this script, would be done by the pipeline settings. So you really don't need this script. It's just here to simplify local development and testing.

---

## Features
  * Robust Backend Setup
    - Terraform State is stored in an S3 bucket, which this script sets up. The bucket is encrypted with a CMK[^1]. The Name and Path of the bucket are both determined by variables such as the account number, module name, and any other variables passed that may be needed.
  * Looks up AWS Account Number
    - feeds that to the module as a variable.
  * Feeds other variables
    - Environment/Organizational Unit (OU)
    - Region
    - Module Name
    - Account Name
  * Compiles paths and variable strings as needed
   - *.tfvars
   - *.tfstate
  * Runs Terraform init, Terraform Refresh, Terraform Plan, and Terraform Apply, for you with all the needed flags and options, based on what you've passed from the CLI.
  * Outputs aditional information at the start and end of any run such as run time, a summary of what your variables are.
  * Safety measures to protect the production aws account
    - You manually have to engage production, as an aditional step, before it procedes. Preventing you from accidentally deploying something you meant to put into dev.
  * Checks to ensure you are referencing credentials that actually exist, and are configured on your system, so you don't have to wait for it to fail with some weird error. This just tells you where to look, and what to do.
  * Allows us to safely and easily switch credentials, or environments with a single flag change
  * Anything else we want it to do!

---
## What does it need from me?

 * [Prerequsites for programatic AWS CLI access](/docs/AWS-CLI-Prereq.md)
 * A few bits of info delemeted by flags


    - `-P <provider>`    - Run using the desired provider specified
        -   aws
    - `-A <account-alias>` - Run using the desired account profile specified. This can be whatever you named the proile in your ~/.aws/config file.
    - `-E <environment>` - Run using the desired OU specified for the environment variable.
        - development
        - other
        - production
        - sandbox
        - security
        - staging
    - `-R <region>` - Run using the desired AWS Region specified
        - us-east-1  (N. Virginia)
        - us-east-2  (Ohio)
        - us-west-1  (N. California)
        - us-west-2  (Oregon)
    - `-M <terraform-module>` - Run using the desired terraform module specified
    - `-V <options>` - Additional variable(s) using uppercase V flag. This is rarely used.
        - dynamically add a varable
        ```
        '-var=my_name=cyril_figgis'
        ```
        - dynamically reference a .tfvars variable file
        ```
        -var-file='environments/seth-sandbox.tfvars'
        ```

    - `-C <command>` - Command you wish to run. Apply is the default if flag isn't used
        - apply
        - refresh
        - taint
        - destroy
        - show
        - import

    - `-O <options>` - Options used with 'Command' flag, if required

#### **Examples:**
- To create, modify, or update a server instance, from a module. With a specified profile to use
  ```bash
  ./run-terraform -P aws -A seth-sandbox -E sandbox -R us-east-1 -M ec2-instance-rundeck -C refresh
  ```

- Taint a module like the hostname on a server build, using the -O option flag. Reapplying the set_hostname resource steps.
  ```bash
  ./run-terraform -P aws -A seth-sandbox -E sandbox -R us-east-1 -M ec2-instance-rundeck -C taint -O null_resource.set_hostname
  ```

- Destroy aka Delete an instance you no longer wish to keep
  ```bash
  ./run-terraform -P aws -A seth-sandbox -E sandbox -R us-east-1 -M ec2-instance-rundeck -C destroy
  ```

- Import existing S3 bucket resource 'terraform-state-123456789123' into terraform.
  ```bash
  ./run-terraform -P aws -A seth-sandbox -E sandbox -R us-east-1 -M s3-terraform-state -C import -O \"module.s3_bucket.aws_s3_bucket.this[0] terraform-state-123456789123\"
  ```

---
[^1]: Chicken & Egg - Because the bucket is encrypted, all modules have the ``encrypt = "true"`` line. Where as, this is commented out on the module **s3-terraform-state**. It's instead inserted as a variable for you, by run-terraform whenever you run the module. That's because the bucket has to be created before terraform can fully run successfully.
Terraform has to be able to drop it's state somewhere so that it can run all the steps in a given module, and know what it's completed, and has left to do. We could tell it to drop it locally on the system running the command, but that gets messy to move it. The easier option is as follows.
The run-terraform script, will instead do an ``s3 ls`` out to see if there the bucket exists. If not it creates it using aws cli commands. It leaves the bucket un-encrypted, and passed the work to the module with the encryption flag set to false, which runs next. This allows terraform to write to the bucket as the **s3-terraform-state** module runs for the first time. As it's running, the module will create the CMK (Customer Managed Key) dedicated to terraform. It'll adjust permissionson the bucket, and link the encryption key to the bucket. This locks down the encryption.
When a followup run happens of that same module, it sees the bucket exists, and skips creating it. It also ensures the ``encrypt = "true"`` variable is included when running that module, and thus, is able to read, and update the bucket where the terraform state lives.
For any other module, none of this matters. By the time any other module is run, this one will have already been run. Thus it must be the first module run on any AWS account. Because all other modules have ``encrypt = "true"`` hard coded.
