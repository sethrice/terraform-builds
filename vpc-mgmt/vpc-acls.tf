locals {
  network_acls = {
    default_inbound = [
      {
        rule_number = 3
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.public_0.cidr_block
        description = "Allow SSH from public subnet 0"
      },
      {
        rule_number = 4
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.public_1.cidr_block
        description = "Allow SSH from public subnet 1"
      },
      {
        rule_number = 5
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.public_2.cidr_block
        description = "Allow SSH from public subnet 2"
      },
      {
        rule_number = 6
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.private_0.cidr_block
        description = "Allow SSH from private subnet 0"
      },
      {
        rule_number = 7
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.private_1.cidr_block
        description = "Allow SSH from private subnet 1"
      },
      {
        rule_number = 8
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.private_2.cidr_block
        description = "Allow SSH from private subnet 2"
      },
      {
        rule_number = 34
        rule_action = "deny"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny SSH from everywhere else"
      },
      {
        rule_number = 35
        rule_action = "deny"
        from_port   = 3389
        to_port     = 3389
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny RDP from everywhere else"
      },
      {
        rule_number = 900
        rule_action = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow anything not already blocked"
      },
    ]
    default_outbound = [
      {
        rule_number = 900
        rule_action = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow all IPv4 traffic to anywhere"
      },
      {
        rule_number     = 901
        rule_action     = "allow"
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        ipv6_cidr_block = "::/0"
        description     = "Allow all IPv6 traffic to anywhere"
      },
    ]
    public_inbound = [
      {
        rule_number = 3
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.public_0.cidr_block
        description = "Allow SSH from public subnet 0"
      },
      {
        rule_number = 4
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.public_1.cidr_block
        description = "Allow SSH from public subnet 1"
      },
      {
        rule_number = 5
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.public_2.cidr_block
        description = "Allow SSH from public subnet 2"
      },
      {
        rule_number = 6
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.private_0.cidr_block
        description = "Allow SSH from private subnet 0"
      },
      {
        rule_number = 7
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.private_1.cidr_block
        description = "Allow SSH from private subnet 1"
      },
      {
        rule_number = 8
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.private_2.cidr_block
        description = "Allow SSH from private subnet 2"
      },
      {
        rule_number = 34
        rule_action = "deny"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny SSH from everywhere else"
      },
      {
        rule_number = 35
        rule_action = "deny"
        from_port   = 3389
        to_port     = 3389
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny RDP from everywhere else"
      },
      {
        rule_number = 900
        rule_action = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow anything not already blocked"
      },
    ]
    public_outbound = [
      {
        rule_number = 900
        rule_action = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow all IPv4 traffic to anywhere"
      },
      {
        rule_number     = 901
        rule_action     = "allow"
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        ipv6_cidr_block = "::/0"
        description     = "Allow all IPv6 traffic to anywhere"
      },
    ]
    private_inbound = [
      {
        rule_number = 3
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.public_0.cidr_block
        description = "Allow SSH from public subnet 0"
      },
      {
        rule_number = 4
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.public_1.cidr_block
        description = "Allow SSH from public subnet 1"
      },
      {
        rule_number = 5
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.public_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.public_2.cidr_block
        description = "Allow SSH from public subnet 2"
      },
      {
        rule_number = 6
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.private_0.cidr_block
        description = "Allow SSH from private subnet 0"
      },
      {
        rule_number = 7
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.private_1.cidr_block
        description = "Allow SSH from private subnet 1"
      },
      {
        rule_number = 8
        rule_action = "allow"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = module.vpc.private_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.private_2.cidr_block
        description = "Allow SSH from private subnet 2"
      },
      {
        rule_number = 34
        rule_action = "deny"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny SSH from everywhere else"
      },
      {
        rule_number = 35
        rule_action = "deny"
        from_port   = 3389
        to_port     = 3389
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny RDP from everywhere else"
      },
      {
        rule_number = 900
        rule_action = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow anything not already blocked"
      },
    ]
    private_outbound = [
      {
        rule_number = 900
        rule_action = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow all IPv4 traffic to anywhere"
      },
      {
        rule_number     = 901
        rule_action     = "allow"
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        ipv6_cidr_block = "::/0"
        description     = "Allow all IPv6 traffic to anywhere"
      },
    ]
    default_network_acl_ingress = [
      {
        rule_no    = 3
        action     = "allow"
        from_port  = 22
        to_port    = 22
        protocol   = "tcp"
        cidr_block = module.vpc.public_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.public_0.cidr_block
        description = "Allow SSH from public subnet 0"
      },
      {
        rule_no    = 4
        action     = "allow"
        from_port  = 22
        to_port    = 22
        protocol   = "tcp"
        cidr_block = module.vpc.public_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.public_1.cidr_block
        description = "Allow SSH from public subnet 1"
      },
      {
        rule_no    = 5
        action     = "allow"
        from_port  = 22
        to_port    = 22
        protocol   = "tcp"
        cidr_block = module.vpc.public_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.public_2.cidr_block
        description = "Allow SSH from public subnet 2"
      },
      {
        rule_no    = 6
        action     = "allow"
        from_port  = 22
        to_port    = 22
        protocol   = "tcp"
        cidr_block = module.vpc.private_subnets_cidr_blocks[0]
        #cidr_block  = data.aws_subnet.private_0.cidr_block
        description = "Allow SSH from private subnet 0"
      },
      {
        rule_no    = 7
        action     = "allow"
        from_port  = 22
        to_port    = 22
        protocol   = "tcp"
        cidr_block = module.vpc.private_subnets_cidr_blocks[1]
        #cidr_block  = data.aws_subnet.private_1.cidr_block
        description = "Allow SSH from private subnet 1"
      },

      {
        rule_no    = 8
        action     = "allow"
        from_port  = 22
        to_port    = 22
        protocol   = "tcp"
        cidr_block = module.vpc.private_subnets_cidr_blocks[2]
        #cidr_block  = data.aws_subnet.private_2.cidr_block
        description = "Allow SSH from private subnet 2"
      },
      {
        rule_no     = 34
        action      = "deny"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny SSH from everywhere else"
      },
      {
        rule_no     = 35
        action      = "deny"
        from_port   = 3389
        to_port     = 3389
        protocol    = "tcp"
        cidr_block  = "0.0.0.0/0"
        description = "Deny RDP from everywhere else"
      },
      {
        rule_no     = 900
        action      = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow anything not already blocked"
      },
    ]
    default_network_acl_egress = [
      {
        rule_no     = 900
        action      = "allow"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_block  = "0.0.0.0/0"
        description = "Allow all IPv4 traffic to anywhere"
      },
      {
        rule_no         = 901
        action          = "allow"
        from_port       = 0
        to_port         = 0
        protocol        = "-1"
        ipv6_cidr_block = "::/0"
        description     = "Allow all IPv6 traffic to anywhere"
      },
    ]
  }
}
