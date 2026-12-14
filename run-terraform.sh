#!/bin/bash
set -o pipefail

##################################################################################################
# run-terraform (v 8.0) - Builder of Worlds...
#
# Written 03/09/2018 by Seth Rice
# ThatFrigginGuy - https://www.linkedin.com/in/seth-rice-says-challenge-accepted/
#
# Contributions:
#   03/09/2018 - Present, Seth Rice (github user: sethrice)
##################################################################################################
# Things to add:
#
#
# Change Log:
# 03/09/18 - 1.0 - Created
# 05/15/20 - 2.6 - Prevent Morty from experiencing his shameful lightswitch & shovel memory, with Rick
#                  proactively taping the light switch.
# 12/05/26 - 8.0 - Refactoring!
# 12/13/26 - 8.1 - Added ability to run terraform modules against a Project VPC, and not just a Server Name.
#                  Also some cheeky comments about Ricky and Morty, and their light switch fiasco.
#
##################################################################################################
#
# Show Options for Usage
function PRINT_USAGE() {
  echo "======================================================================================================"
  echo " Manual Usage: $0 -P <provider> -A <account> -E <environment> -R <region> -M <terraform-module> -T <Ticket-Number> -C <command>"
  echo
  echo "    -P <provider>           Run using the desired cloud provider specified"
  echo "                              * aws (Amazon Web Services)"
  echo "                              * azure (Microsoft Azure)-not-ready-for-primetime"
  echo "                              * gcp (Google Cloud Platform)-not-ready-for-primetime"
  echo "                              * esx (ESX)-not-ready-for-primetime"
  echo
  echo "    -A <account-alias>      Run using the desired account profile specified. This can be whatever you named the"
  echo "                            proile in your ~/.aws/config file."
  echo
  echo "    -E <environment>        Run using the desired OU specified for the environment variable."
  echo "                              * development"
  echo "                              * other"
  echo "                              * production"
  echo "                              * root  (the organization root AWS account. Not a root user account)" 
  echo "                              * sandbox"
  echo "                              * security"
  echo "                              * staging"
  echo
  echo "    -R <region>             Run using the desired AWS Region specified"
  echo "                              * us-east-1  (N. Virginia)"
  echo "                              * us-east-2  (Ohio)"
  echo "                              * us-west-1  (N. California)"
  echo "                              * us-west-2  (Oregon)"
  echo
  echo "    -M <terraform-module>   Run using the desired terraform module specified"
  echo
  echo "    -V <options>            Additional variable(s) using uppercase V flag. This is rarely used."
  echo "                              * '-var=my_name=cyril_figgis'"
  echo "                              * -var-file='environments/sandbox-seth.tfvars'"
  echo "                              * '-lock=false'"
  echo "                                    Sorry but you still have to delete the .tflock file in S3 manually if it were created."
  echo "                                    This lock file can be orphaned if you cancel the terraform apply mid run." 
  echo
  echo "    -S <server>             Server name you wish to target."
  echo 
  echo "    -X <Project-VPC>       Project VPC name you wish to target."
  echo
  echo "    -T <ticket>             Jira ticket number you wish to associate with the resource or github PR of change."
  echo "                              NOTE:"
  echo "                                  The ticket number will be a tag, and pass as a variable in some modules as"
  echo "                                  part of the resource name."
  echo "                                  For example with the DFIR modules: ec2-instance-DFIR-Kali, s3-dfir-sec-xxxx"
  echo "                                  A new DFIR EC2 instance will find and mount the S3 bucket based on this value."
  echo "                                  Since we don't want to recreate the existing bucket, when building the ec2 instance,"
  echo "                                  we need to use the same ticket number as the existing bucket we wish to link."
  echo
  echo "    -C <command>            Command you wish to run. Apply is the default if flag isn't used"
  echo "                              * apply"
  echo "                              * refresh"
  echo "                              * taint"
  echo "                              * destroy"
  echo "                              * show"
  echo "                              * import"
  echo "                              * manual"
  echo
  echo "    -O <options>            Options used with 'Command' flag, if required"
  echo
  echo
  echo " Examples:"
  echo "        To create, modify, or update a server instance, from a module. With a specified profile to use"
  echo "	  $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M ec2-instance-rundeck -T rl-1234 -C refresh"
  echo
  echo "        Taint a module like the hostname on a server build, using the -O option flag. Reapplying the set_hostname resource steps."
  echo "    $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M ec2-instance-rundeck -T rl-1234 -C taint -O null_resource.set_hostname"
  echo
  echo "        Destroy aka Delete an instance you no longer wish to keep"
  echo "    $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M ec2-instance-rundeck -T rl-1234 -C destroy"
  echo
  echo "        Create or Modify Project VPC"
  echo "    $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M vpc-int-project -X project-vpc-name -T rl-1234 -C refresh"
  echo
  echo "        Import existing S3 bucket resource 'terraform-state-123456789123' into terraform."
  echo "    $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M s3-terraform-state -T rl-1234 -C import -O \"module.s3_bucket.aws_s3_bucket.this[0] terraform-state-123456789123\""
  echo
  echo "       To Create, Modify, or Update a related S3 bucket for the Kali DFIR instance below, with a ticket number"
  echo "    $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M s3-dfir-sec-xxxx -T rl-1234 -C refresh"
  echo "         |__ "
  echo "              To Create, Modify, or Update an ec2 instance, with a specified EC2 Server Name, with a ticket number"
  echo "          $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M ec2-instance-DFIR-Kali -S DFIR-seth-server -T sec-1234 -C refresh"
  echo
  echo "        Use dynamic variable to feed terraform credentials from 1Password"
  echo "    export API=\$(op item get \"ESX API - sandbox-seth-api-key\" --fields credential --reveal)  APP=\$(op item get \"ESX API - sandbox-seth-app-key\" --reveal) ; $0 -P aws -A sandbox-seth -E sandbox -R us-east-1 -M esxi-host -S esxi-01 -T sec-1234 -C refresh -V '-var=dd_api_key=\"\$API\" -var=dd_app_key=\"\$APP\"'"
  echo
  echo
  echo " Note:"
  echo " ...nothing at this time..."
  echo
  echo
  echo " Summary:"
  echo " Run terraform module with the proper variables, but without having to type in all"
  echo " the annoying jazz, or complete all the annoying steps to make each run happen properly."
  echo
  echo " Also gain confidence in your code, because this allows you to use the same exact code"
  echo " in production, that passed your tests in dev. By using the environment flag to toggle"
  echo " where the build lands. "
  echo
  echo " IAM User AWS CLI Access Key credentials in the .aws/* files are required for this all to work."
  echo
  echo "   Standard Format   <account>"
  echo "                     sandbox-seth"
  echo "                     sandbox-cfiggis"
  echo "                     data-development"
  echo "                     dfir"
  echo "                     infra-production"
  echo
  echo
  echo " Documentation:"
  echo " https://github.com/sethrice/terraform-builds/tree/main/run-terraform.md "
  echo "==========================================================================================="
  echo
  exit 3
}

# Get AWS acct number tied to userprofile
function AWS_GET_ACCT_NUM {
  AWS_ACCT=$(export AWS_PROFILE=$ACCOUNT ; aws sts get-caller-identity | jq .Account | tr -d '"')
  echo $AWS_ACCT
}

# Check to see if there is a KMS alias for a terraform-state-key
function AWS_GET_ACCT_KMS_TFSTATE {
  AWS_TFSTATE=$(export AWS_PROFILE=$ACCOUNT ; aws kms list-aliases | jq '.Aliases[].AliasName' | tr -d '"' | awk -F '/' '{print $NF}' | grep terraform-state-key)
  echo $AWS_TFSTATE
}

##############
# Constants
##############
#
BASE_REPO_DIR=$(pwd)
#
######
USER=$(whoami)
HOME=$(dirname ~/.)
TFBIN=$(which terraform)
# try to be more flexible about $CODE_ROOT location
if [ -z "$CODE_ROOT" ]; then
  CODE_ROOT=$BASE_REPO_DIR
fi
if [ ! -d "$CODE_ROOT" ]; then
  echo "$CODE_ROOT does not exist! Set 'BASE_REPO_DIR' path, and try again."
  echo "!!! Exiting $0 !!!"
  exit 1
fi

AWS_USER_CONF="$HOME/.aws/config"
AWS_USER_CREDS="$HOME/.aws/credentials"

# Options used if not otherwise specified at the CLI
COMMAND="apply"

# Get AWS Account ID number for the account profile specified. This is used to create the terraform state bucket, populate tag values, among other things. 
function GET_AWS_ACCT {
  if [[ $PROVIDER = 'aws' ]] ; then
    aws_get_acct_num=$(AWS_GET_ACCT_NUM)
    ACCT="$aws_get_acct_num"
    echo $ACCT
  fi
}

# Prevent Morty from experiencing his shameful lightswitch & shovel memory, with Rick proactively taping the light switch.
function LIGHT_SWITCH_TAPE {
  RESP1=
  while [[ "$RESP1" != "cancel" && "$RESP1" != "engage-production" ]] ; do
    echo -ne "WARNING!

    You are initiating a terraform run against a production environment.
    Type 'ENGAGE-PRODUCTION' to continue.
    Type 'CANCEL' to gracefully exit the script.
    :  "
    read RESP1
      RESP1=`echo $RESP1 | tr [[:upper:]] [[:lower:]]`
      case $RESP1 in
          engage-production )
            echo "Production Environment Engaged"
            echo
            ;;
          cancel )
            echo "The $0 script will now exit."
            exit 1
            ;;
      esac
  done
}

function SHOW_ALL {
  RESP2=
  while [[ "$RESP2" != "cancel" && "$RESP2" != "y" ]] ; do
    echo -ne "Would you like to export the full 'show' output to a file?
    Type 'y' to continue, and export the full 'show' output to a file for review.
    Type 'n' to to recieve only the plan, visible on screen.
    :  "
    read RESP2
      RESP2=`echo $RESP2 | tr [[:upper:]] [[:lower:]]`
      case $RESP2 in
          y )
            echo "Running Module Show Export to file $TFMODULE-$(date +%F_%T)"
              eval $run_aws_show > "$TFMODULE-$(date +%F_%T)" || exit $?
              echo "File $TFMODULE-$(date +%F_%T) created with full 'show' output for review."
              exit 1
            ;;
          n )
            echo "The above Plan only, is shown above on screen."
            eval $run_aws_show || exit $?
            exit 1
            ;;
      esac
  done
}

function TF_STATE_BUCKET {
  # Look for terraform state bucket, create it if it's not there.
  FIND_BUCKET=$(export AWS_PROFILE=$ACCOUNT ; aws s3 ls | awk '{print $NF}' | grep -i "^terraform-state-$get_aws_acct")
  if [[ "$FIND_BUCKET" != "terraform-state-$get_aws_acct" ]] ; then
    echo
    echo "terraform-state-$get_aws_acct - Not Found... Creating now..."
    export AWS_PROFILE=$ACCOUNT ; aws s3 mb s3://terraform-state-$get_aws_acct --region $REGION
    echo "Buckets:"
    export AWS_PROFILE=$ACCOUNT ; aws s3 ls
    echo
  else
    echo "Bucket $FIND_BUCKET located... Moving along..."
    echo
  fi
}

# function TF_STATE_LOCK_TABLE {
#   # Look for the terraform state lock table, create it if it's not there.
#   FIND_TABLE=$(export AWS_PROFILE=$ACCOUNT ; aws dynamodb list-tables --region $REGION | grep -i "\"terraform-state-$get_aws_acct\"")
#   if [[ -z "$FIND_TABLE" ]] ; then
#     echo
#     echo "terraform-state-$get_aws_acct (lock table) - Not Found... Creating now..."
#     export AWS_PROFILE=$ACCOUNT ; aws dynamodb create-table \
#       --table-name terraform-state-$get_aws_acct \
#       --attribute-definitions AttributeName=LockID,AttributeType=S \
#       --key-schema AttributeName=LockID,KeyType=HASH \
#       --billing-mode PROVISIONED \
#       --provisioned-throughput ReadCapacityUnits=5,WriteCapacityUnits=5 \
#       --region $REGION
#     export AWS_PROFILE=$ACCOUNT ; aws dynamodb wait table-exists --table-name terraform-state-$get_aws_acct --region $REGION
#     echo
#   else
#     echo "Lock table terraform-state-$get_aws_acct located... Moving along..."
#     echo
#   fi
# }

#
##############
while true ; do
# Either P, E, R, M are required.
# S, T, C, O are not required, but do requires an entry, if used.
  getopts ':P:A:E:R:M:X:S:T:C:O:V:' OPT
  if [ "$OPT" = '?' ] ; then break; fi;
  case "$OPT" in
     "P") PROVIDER="$OPTARG";;
     "A") ACCOUNT="$OPTARG";;
     "E") ENVIRONMENT="$OPTARG";;
     "R") REGION="$OPTARG";;
     "M") TFMODULE="$OPTARG";;
     "X") PVPC="$OPTARG";;
     "S") SERVER="$OPTARG";;
     "T") TICKET="$OPTARG";;
     "C") COMMAND="$OPTARG";;
     "O") OPTIONS="$OPTARG";;
     "V") ADDVAR="$OPTARG";;
       :) echo "!!! -$OPTARG Requires an Argument !!!"; PRINT_USAGE;;
  esac
done

# Pick Somethin' Yo!
if [[ ! $PROVIDER && ! $ACCOUNT && ! $ENVIRONMENT && ! $REGION && ! $TFMODULE && ! $TICKET ]] ; then
  PRINT_USAGE
fi

function RUN_IT {
echo
echo "=========================================================================="
echo "          Selected Variables"
echo "=========================================================================="
echo "Provider:           $PROVIDER"
  if [[ $PROVIDER = 'aws' ]] ; then
      get_aws_acct=$(GET_AWS_ACCT)
      # Add Line to Selected Variables Print Out, showing AWS Account Number Info
      echo "                      |__ AWS Acct #: $get_aws_acct"
      # Add Line to Selected Variables Print Out, showing AWS Region
      echo "                      |__ AWS Region: $REGION"
      if [[ $OPTIONS ]] ; then
        if [[ $OPTIONS == *"secret"* ]] ; then
          # Add Line to Selected Variables Print Out, showing Terraform options passed
          echo "                      |__ Terraform Command: $COMMAND"
          echo "                      |__ Terraform Command Options: ****Secret-Concealed****"
        else
          # Add Line to Selected Variables Print Out, showing Terraform options passed
          echo "                      |__ Terraform Command: $COMMAND"
          echo "                      |__ Terraform Command Options: $OPTIONS"
        fi
      fi
      if [[ $ADDVAR ]] ; then
        if [[ $ADDVAR == *"secret"* ]] ; then
          # Add Line to Selected Variables Print Out, showing Terraform Additional Variable passed
          echo "                      |__ Terraform Additional Variable: ****Secret-Concealed****"
        else
          # Add Line to Selected Variables Print Out, showing Terraform Additional Variabl passed
          echo "                      |__ Terraform Additional Variable: $ADDVAR"
        fi
      fi
  fi
echo "Account: $ACCOUNT"
echo "Environment: $ENVIRONMENT"
echo "Ticket: $TICKET"
if [[ $PVPC ]] ; then
# Add line only if a PVPC (Project VPC) value is given
echo "Project VPC: $PVPC"
fi
if [[ $SERVER ]] ; then
# Add line only if a SERVER value is given
echo "Server Name: $SERVER"
fi
echo "Full Module Path:"
echo "  $CODE_ROOT/$TFMODULE"
echo "Command:    $COMMAND"
echo "=========================================================================="
echo
# Run our Terraform Module as Specified in AWS
if [[ $PROVIDER = "aws" ]] ; then

  echo "AWS Provider Engaged"
  echo "Targeting work for VPC Module: $TFMODULE"
  # Allow for successful run of s3-terraform-state module, if its being run the first time, and the kms key doesn't exist yet. As well as any subsuquent times when its run again, and the key already exists. All other modules run unaffected.
  # The key variable is commented out in s3-terraform-state module's backend config. Thus allowing us to inject it into the CLI like this on the fly. Otherwise if defined like in all other modules, and not in existance, it'd hork something fierce.
  if [[ $TFMODULE != "s3-terraform-state" ]] ; then
    echo "Running init with backend config as written in the $TFMODULE main.tf"
    if [[ $PVPC ]] ; then
      echo "Targeting work for desired Project VPC: $PVPC"
      run_aws_init='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; rm -fr .terraform .terraform.lock.hcl *tfstate* *tfplan ; pwd ; $TFBIN init -backend-config="bucket=terraform-state-'"$get_aws_acct"'" -backend-config="key=terraform-aws-builds/'"$TFMODULE"'_'"$PVPC"'_'"$REGION"'/terraform.tfstate" -input=false)'
      run_aws_refresh='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN refresh -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT"_"$PVPC".tfvars' -var 'ticket="$TICKET"' $ADDVAR )'
      run_aws_show='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN show)'
      run_aws_taint='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN taint "$OPTIONS")'
      run_aws_apply='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false tfplan.tfplan)'
      run_aws_apply_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false destroy.tfplan)'
      run_aws_import='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN import -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT"_"$PVPC".tfvars' -var 'ticket="$TICKET"' $ADDVAR $OPTIONS)'
      run_aws_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT"_"$PVPC".tfvars' -var 'ticket="$TICKET"' $ADDVAR "$OPTIONS")'
      run_aws_plan='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE; pwd ; $TFBIN plan -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT"_"$PVPC".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=tfplan.tfplan)'
      run_aws_plan_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN plan -destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT"_"$PVPC".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=destroy.tfplan)'
    elif [[ $SERVER ]] ; then
      echo "Targeting work for desired Server: $SERVER"
      run_aws_init='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; rm -fr .terraform .terraform.lock.hcl *tfstate* *tfplan ; pwd ; $TFBIN init -backend-config="bucket=terraform-state-'"$get_aws_acct"'" -backend-config="key=terraform-builds/'"$TFMODULE"'_'"$SERVER"'_'"$REGION"'/terraform.tfstate" -input=false)'
      run_aws_refresh='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN refresh -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var 'r53_name="$SERVER"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR )'
      run_aws_show='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN show)'
      run_aws_taint='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN taint "$OPTIONS")'
      run_aws_apply='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false tfplan.tfplan)'
      run_aws_apply_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false destroy.tfplan)'
      run_aws_import='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN import -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var 'r53_name="$SERVER"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR $OPTIONS)'
      run_aws_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var 'r53_name="$SERVER"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR "$OPTIONS")'
      run_aws_plan='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE; pwd ; $TFBIN plan -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var 'r53_name="$SERVER"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=tfplan.tfplan)'
      run_aws_plan_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN plan -destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var 'r53_name="$SERVER"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=destroy.tfplan)'
    elif [[ ! $SERVER ]] ; then
      run_aws_init='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; rm -fr .terraform .terraform.lock.hcl *tfstate* *tfplan ; pwd ; $TFBIN init -backend-config="bucket=terraform-state-'"$get_aws_acct"'" -backend-config="key=terraform-builds/'"$TFMODULE"'_'"$REGION"'/terraform.tfstate" -input=false)'
      run_aws_refresh='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN refresh -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR )'
      run_aws_show='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN show)'
      run_aws_taint='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN taint "$OPTIONS")'
      run_aws_apply='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false tfplan.tfplan)'
      run_aws_apply_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false destroy.tfplan)'
      run_aws_import='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN import -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR $OPTIONS)'
      run_aws_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR "$OPTIONS")'
      run_aws_plan='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE; pwd ; $TFBIN plan -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=tfplan.tfplan)'
      run_aws_plan_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN plan -destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=destroy.tfplan)'
    fi
  else
    kms_tfstate=$(AWS_GET_ACCT_KMS_TFSTATE)
    if [[ $kms_tfstate = "terraform-state-key" ]] ; then
      echo "Running init backend config with an injected additional kms_key_id value, along with what is written in the $TFMODULE main.tf"
      run_aws_init='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; rm -fr .terraform .terraform.lock.hcl *tfstate* *tfplan ; pwd ; $TFBIN init -backend-config="bucket=terraform-state-'"$get_aws_acct"'" -backend-config="key=terraform-builds/'"$TFMODULE"'_'"$REGION"'/terraform.tfstate" -backend-config="kms_key_id=alias/terraform-state-key" -input=false)'
      run_aws_refresh='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN refresh -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR )'
      run_aws_show='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN show)'
      run_aws_taint='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN taint "$OPTIONS")'
      run_aws_apply='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false tfplan.tfplan)'
      run_aws_apply_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false destroy.tfplan)'
      run_aws_import='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN import -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR $OPTIONS)'
      run_aws_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR "$OPTIONS")'
      run_aws_plan='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE; pwd ; $TFBIN plan -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=tfplan.tfplan)'
      run_aws_plan_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN plan -destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=destroy.tfplan)'
    else
      echo "Running init with backend config as written in the $TFMODULE main.tf"
      run_aws_init='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; rm -fr .terraform .terraform.lock.hcl *tfstate* *tfplan ; pwd ; $TFBIN init -backend-config="bucket=terraform-state-'"$get_aws_acct"'" -backend-config="key=terraform-builds/'"$TFMODULE"'_'"$REGION"'/terraform.tfstate" -input=false)'
      run_aws_refresh='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN refresh -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR )'
      run_aws_show='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN show)'
      run_aws_taint='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN taint "$OPTIONS")'
      run_aws_apply='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false tfplan.tfplan)'
      run_aws_apply_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN apply -input=false destroy.tfplan)'
      run_aws_import='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN import -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR $OPTIONS)'
      run_aws_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR "$OPTIONS")'
      run_aws_plan='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE; pwd ; $TFBIN plan -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=tfplan.tfplan)'
      run_aws_plan_destroy='(export AWS_PROFILE=$ACCOUNT ; cd $CODE_ROOT/$TFMODULE ; pwd ; $TFBIN plan -destroy -var 'account="$ACCOUNT"' -var 'environment="$ENVIRONMENT"' -var 'environment_acct="$get_aws_acct"' -var 'region="$REGION"' -var-file='environments/"$ACCOUNT".tfvars' -var 'ticket="$TICKET"' $ADDVAR -input=false -out=destroy.tfplan)'
    fi
  fi


  elif [[ $ENVIRONMENT == *"dev"* ]] ; then # We assume there isn't going to be a prod named account in the dev environment, which would be silly if there was. Can you imagine?
    echo "$ACCOUNT - Development Environment Engaged" # This skips the light switch tape, because we assume there isn't a prod account in the dev environment.
    echo
  elif [[ $ENVIRONMENT == *"other"* ]] ; then # We don't assume there won't be a prod account in the "other" enviornment.
    echo "$ACCOUNT - IT Services Environment Engaged" # This skips the light switch tape, because we confirmed the name doesn't have prod in it.
    if [[ $ACCOUNT == *"prod"* ]] ; then # Bollocks, there's prod, lets pay attention to this, and make sure Morty doesn't accidentally flip the wrong light switch.
      echo "$ACCOUNT - Is a production account, protected by the light switch tape." # Show the account name, and that it's protected by the light switch tape.
      if [[ $USER = "rundeck" ]] ; then # If it's rundeck, we don't care, because rundeck is Rick, and Rick doesn't care about Morty. I mean, he does, but no tape is going to stop Rick from flipping the light switch, and running the terraform module.
        echo
        # Rundeck might as well be Rick
      else
        echo
        # Ensure Morty flips the left most light switch the first time, and no others shamefully by accident.
        LIGHT_SWITCH_TAPE
      fi
    echo
    fi
  elif [[ $ENVIRONMENT == *"sandbox"* ]] ; then # Morty is in a sandbox, and he can play with the light switches all he wants, because it's not prod.
    echo "$ACCOUNT - Sandbox Environment Engaged" # Don't throw sand Grandpa Rick!
    echo
  elif [[ $ENVIRONMENT == *"security"* ]] ; then # Rick should probably care about this one, but he's Rick, and Security enviornments are not on a cobb. So...
    echo "$ACCOUNT - Security Environment Engaged"
    echo
  elif [[ $ENVIRONMENT == *"prod"* ]] || [[ $ACCOUNT == *"prod"* ]] ; then # Yeah, nobody want's to have to grab a shovel, Morty. So we protect the prod accounts with light switch tape, and make sure Morty doesn't flip the wrong switch.
    echo "$ACCOUNT - Production Environment Engaged" # Seriously, Morty, don't flip the wrong light switch. It's a production account.
    echo "It's protected by the light switch tape, Morty."
    if [[ $USER = "rundeck" ]] ; then # Unless of course Rick is doing the work. Then let it happen, as Rundeck is Rick. 
      echo
      # Rundeck might as well be Rick
    else
      echo
      # Ensure Morty flips the left most light switch the first time, and no others shamefully by accident.
      LIGHT_SWITCH_TAPE
    fi
  fi
  if [[ $TFMODULE == "s3-terraform-state" ]] ; then # Checks to see if there is a terraform-state bucket in the AWS account. If not, it creates one.
    TF_STATE_BUCKET
  fi
  #TF_STATE_LOCK_TABLE
  if [[ $COMMAND = "apply" ]] ; then # I mean if you want, you can do this, but it's not the most common way to run this terraform wrapper. It's more common to do a refresh first, then apply the changes. Which the refresh command does for you. But if you want to do it this way, then go for it, Morty. Just don't break anything, Morty. You know how Rick gets when you break stuff, Morty.
    echo "Initializing Module"
      eval $run_aws_init || exit $?
      echo
    echo "Running Module Plan"
      eval $run_aws_plan || exit $?
      echo
    echo "Running Module Apply"
      eval $run_aws_apply || exit $?
      echo
  elif [[ $COMMAND = "show" ]] ; then # See what you are about to break, or not break. But select this to exit out, so it doesn't do anything yet. 
    echo "Initializing Module"
      eval $run_aws_init || exit $?
      echo
    echo "Running Module Plan"
      eval $run_aws_plan || exit $?
      echo
    SHOW_ALL
      echo
  elif [[ $COMMAND = "refresh" ]] ; then # run-terraform like a boss friend. Look to see what's out there, then apply the code changes accordingly. This is the most common way to run terraform, and is the default if no command is specified.
    echo "Initializing Module"
      eval $run_aws_init || exit $?
      echo
    echo "Refreshing Module"
      eval $run_aws_refresh || exit $?
      echo
    echo "Running Module Plan" || exit $?
      eval $run_aws_plan || exit $?
      echo
    echo "Running Module Apply" || exit $?
      eval $run_aws_apply  || exit $?
      echo
  elif [[ $COMMAND = "taint" ]] ; then # You do so with great prejiduce, and a furrowed brow.
    echo "Initializing Module"
      eval $run_aws_init || exit $?
      echo
    echo "Refreshing Module"
      eval $run_aws_refresh || exit $?
      echo
    echo "Refreshing Taint"
      # Someone should add a loop based on presense of a comma ',' so we can do multiple taints with one command.
      # It will have to split the $OPTIONS value out, but yeah that would be neato-speedo.
      eval $run_aws_taint || exit $?
      echo
    echo "Running Module Plan"
      eval $run_aws_plan || exit $?
      echo
    echo "Running Module Apply"
      eval $run_aws_apply || exit $?
      echo
  elif [[ $COMMAND = "destroy" ]] ; then # Frag out!
    echo "Initializing Module"
      eval $run_aws_init || exit $?
      echo
    echo "Refreshing Module"
      eval $run_aws_refresh || exit $?
      echo
    echo "Running Module Plan -destroy"
      eval $run_aws_plan_destroy || exit $?
      echo
    echo "Running Module Apply"
      eval $run_aws_apply_destroy || exit $?
      echo
  elif [[ $COMMAND = "import" ]] ; then # Someone or something made it before you tried to with this terraform module. So now you have to import it. Like a chump. This is a bit of a pain in the butt, but it works.
    echo "Initializing Module"
      eval $run_aws_init || exit $?
      echo
    echo "Refreshing Module"
      eval $run_aws_refresh || exit $?
      echo
    echo "Running Module Import"
      eval $run_aws_import || exit $?
      echo
    echo "Running Module Plan"
      eval $run_aws_plan || exit $?
      echo
    echo "Running Module Apply"
      eval $run_aws_apply || exit $?
      echo
  elif [[ $COMMAND = "manual" ]] ; then # So you want to know how to run each step manually, and not have the script do it for you. Well, Morty, here you go. Just copy and paste each command, and run them one at a time. Sometimes though, the variables don't out put correctly, so you might have to edit the command a bit. But this is how you do it manually, Morty.
    echo "Init Command"
      echo $run_aws_init
      echo
    echo "Refresh Command"
      echo $run_aws_refresh
      echo
    echo "Import Command"
      echo $run_aws_import
      echo
    echo "Taint Command"
      echo $run_aws_taint
      echo
    echo "Destroy Command"
      echo $run_aws_plan_destroy
      echo
    echo "Apply Destroy Command"
      echo $run_aws_apply_destroy
      echo
    echo "Plan Command"
      echo $run_aws_plan
      echo
    echo "Apply Command"
      echo $run_aws_apply
      echo

  elif [[ ${#@} == 0 ]] ; then
   echo "!!! INVALID OPTION: -$OPTARG !!!"
   PRINT_USAGE
  # Only will see this if something broke
  else
   echo 'option value noworky'
   exit 2
  fi

### FOR SOME REASON this breaks on my ubuntu box with bash, but not my macbook with zshrc. So I commented it out for now.
### this was a first run, with no bucket. which we don't test every often. So maybe the chicken and egg battle has ensued once more?
### but then I had to do an import of the bucket, which is a bunch of crap. Never in all my days has it pulled that. Then it errored
### again on it, like a chump, even though it wasn't there. I reran with a refresh, and all was well, no errors. So i'm befuddled. 
# # Exit if invalid flags are used
# elif [[ ${#@} == 0 ]] ; then
#  echo "!!! INVALID OPTION: -$OPTARG !!!"
#  PRINT_USAGE
# # Only will see this if something broke
# else
#  echo 'flag value noworky'
#  exit 2
#fi
}

# Time the job
start_time="$(date -u +%s)"
echo "Starting $0 magic..."
RUN_IT
end_time="$(date -u +%s)"
elapsed="$(($end_time-$start_time))"
timer=`printf '%02dh:%02dm:%02ds\n' $(($elapsed/3600)) $(($elapsed%3600/60)) $(($elapsed%60))`
echo "This Terraform Job took $timer to complete"

exit 0