[back](/README.md)
# Fun Trixs and Oneliners to view and parse data

### **Query all AWS Accounts showing VPC's and related Subnet CIDRs**

```bash
clear; for i in $(awsume -l | awk '{print $1}' | grep -Evi '(Listing|\=|PROFILE|default|legacy|-role|mytest)') ; do echo -n "$i," && aws ec2 describe-vpcs --profile $i | jq '.Vpcs[] | (.Tags[]|select(.Key=="Account_Number")|.Value // "-")+","+(.Tags[]|select(.Key=="Account")|.Value // "-")+","+(.Tags[]|select(.Key=="Environment")|.Value // "-")+","+(.Tags[]|select(.Key=="Name")|.Value // "-")+","+(.VpcId)+","+(.CidrBlock)'; done
```

Wanna see the /18 and /22 in color to point it out from the rest, without leaving the rest out? Add the following after the "; done" bit.

```| grep --color -e "^" -e  '/18' -e '/22'```


#
### **Query all EC2 instances for all accounts and show related VPCID, private and public IPs**

```bash
clear; for i in $(awsume -l | awk '{print $1}' | grep -Evi '(Listing|\=|PROFILE|default|legacy|-role|mytest)') ; do echo "$i," && aws ec2 describe-instances --profile $i | jq '.Reservations[].Instances[] | (.Tags[]|select(.Key == "Name")|.Value)+","+(.InstanceId)+","+(.Tags[]|select(.Key == "Name")|.Value)+","+(.VpcId)+","+(.PrivateIpAddress)+","+(.PublicIpAddress)'; done
```