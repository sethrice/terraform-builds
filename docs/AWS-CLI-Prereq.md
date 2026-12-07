[back](/README.md)
# **AWS CLI Prerequesites**


## **What's this?**
To do any AWS CLI work, you'll need to be able to authenticate with MFA, to the AWS account you've been granted access to. The account may have multiple roles you can assume. So the easiest way to do this is to setup a `~/.aws/config` profile based on the AWS account alone. Since you can easily toggle between roles using the same creds, by reinitiating the auth session.

## **Do I have to use this?**
A-yeah, sorry. You need to use MFA.

---

## Packages your macbook will need
  * HomeBrew - 'brew'
    - [Official Documentation](https://docs.brew.sh/Installation) for homebrew install.
  * Terraform - 'brew'
    - [Official Documentation](https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli) for terraform install using brew.
  * AWS CLI - 'aws'
    - [Official Documentation](https://formulae.brew.sh/formula/awscli) for Brew Install (the suggested method).
    - [Official Documentation](https://docs.aws.amazon.com/cli/v1/userguide/install-macos.html) from AWS, if you want to do it that way instead of with brew.

  * 1Password CLI - 'op'
    - [Official Documentation](https://support.1password.com/command-line-getting-started/) for 'op' install.

## Packages your Linux distro will need
  * Apt Packages
    - 
  * Terraform
    - add deets for installing
  * AWS CLI
    - add sections for installing