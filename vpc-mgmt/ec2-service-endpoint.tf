# Create a security group for the VPC endpoint
resource "aws_security_group" "ec2_endpoint_sg" {
  name        = "ec2-endpoint-sg_${var.region}"
  description = "Security group for EC2 VPC endpoint"
  vpc_id      = module.vpc.vpc_id
  ingress {
    from_port = 443
    to_port   = 443
    protocol  = "tcp"
    cidr_blocks = [data.aws_vpc.selected.cidr_block
    ]

  }
  tags = merge(local.tags, tomap({
    "Name"           = "mgmt-vpc-EC2-Endpoint-SG_${var.region}"
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "mgmt.${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = var.region
  }))
}

# Create the VPC endpoint for EC2
resource "aws_vpc_endpoint" "ec2" {
  vpc_id            = module.vpc.vpc_id
  service_name      = "com.amazonaws.${var.region}.ec2"
  vpc_endpoint_type = "Interface"
  security_group_ids = [
    aws_security_group.ec2_endpoint_sg.id,
  ]
  subnet_ids          = module.vpc.private_subnets
  private_dns_enabled = true
  tags = merge(local.tags, tomap({
    "Name"           = "mgmt-vpc-EC2-Endpoint_${var.region}"
    "Account_Number" = local.env_acct
    "Account"        = var.account
    "Environment"    = local.env
    "Domain"         = "mgmt.${local.r53_acct_domain}"
    "Ticket"         = var.ticket
    "Region"         = var.region
  }))
}

## Leaving this out for now. The resource below is used to enforce IMDSv2 on EC2 instances.
## However this breaks things for DuploCloud deployments currently. So it must remain as "Optional" for now.
# resource "aws_ec2_instance_metadata_defaults" "enforce-imdsv2" {
#   http_tokens                 = "required"
#   http_put_response_hop_limit = 1
#   instance_metadata_tags      = "enabled"
# }
