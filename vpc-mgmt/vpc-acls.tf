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
      # {
      #   rule_number = 11
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.176.138/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.176.138"
      # },
      # {
      #   rule_number = 12
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.193.69/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.193.69"
      # },
      # {
      #   rule_number = 13
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.206.225/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.206.225"
      # },
      # {
      #   rule_number = 14
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.195.101/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.195.101"
      # },
      # {
      #   rule_number = 15
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.245.137/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.245.137"
      # },
      # {
      #   rule_number = 16
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.184.187/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.184.187"
      # },
      # {
      #   rule_number = 17
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "169.224.165.219/32"
      #   description = "Allow HTTPS from GlobalProtect 169.224.165.219"
      # },
      # {
      #   rule_number = 18
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.241.109/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.241.109"
      # },
      # {
      #   rule_number = 19
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.241.127/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.241.127"
      # },
      # {
      #   rule_number = 20
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.205.121/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.205.121"
      # },
      # {
      #   rule_number = 21
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.205.89/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.205.89"
      # },
      # {
      #   rule_number = 22
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "165.1.204.15/32"
      #   description = "Allow HTTPS from GlobalProtect 165.1.204.15"
      # },
      # {
      #   rule_number = 23
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "208.127.68.75/32"
      #   description = "Allow HTTPS from GlobalProtect 208.127.68.75"
      # },
      # {
      #   rule_number = 24
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.75.252/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.75.252"
      # },
      # {
      #   rule_number = 25
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.75.253/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.75.253"
      # },
      # {
      #   rule_number = 26
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.235.231/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.235.231"
      # },
      # {
      #   rule_number = 27
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.235.245/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.235.245"
      # },
      # {
      #   rule_number = 28
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.203.33/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.203.33"
      # },
      # {
      #   rule_number = 29
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.203.38/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.203.38"
      # },
      # {
      #   rule_number = 30
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "134.231.160.11/32"
      #   description = "Allow HTTPS from GlobalProtect 134.231.160.11"
      # },
      # {
      #   rule_number = 31
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "134.231.160.12/32"
      #   description = "Allow HTTPS from GlobalProtect 134.231.160.12"
      # },
      # {
      #   rule_number = 32
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.93.242/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.93.242"
      # },
      # {
      #   rule_number = 33
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "169.224.174.158/32"
      #   description = "Allow HTTPS from GlobalProtect 169.224.174.158"
      # },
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
        rule_number = 11
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.176.138/32"
        description = "Allow HTTPS from GlobalProtect 144.125.176.138"
      },
      {
        rule_number = 12
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "69.84.193.69/32"
        description = "Allow HTTPS from GlobalProtect 69.84.193.69"
      },
      {
        rule_number = 13
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "69.84.206.225/32"
        description = "Allow HTTPS from GlobalProtect 69.84.206.225"
      },
      {
        rule_number = 14
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "69.84.195.101/32"
        description = "Allow HTTPS from GlobalProtect 69.84.195.101"
      },
      {
        rule_number = 15
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.245.137/32"
        description = "Allow HTTPS from GlobalProtect 144.125.245.137"
      },
      {
        rule_number = 16
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.184.187/32"
        description = "Allow HTTPS from GlobalProtect 144.125.184.187"
      },
      {
        rule_number = 17
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "169.224.165.219/32"
        description = "Allow HTTPS from GlobalProtect 169.224.165.219"
      },
      {
        rule_number = 18
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.241.109/32"
        description = "Allow HTTPS from GlobalProtect 144.125.241.109"
      },
      {
        rule_number = 19
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.241.127/32"
        description = "Allow HTTPS from GlobalProtect 144.125.241.127"
      },
      {
        rule_number = 20
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "69.84.205.121/32"
        description = "Allow HTTPS from GlobalProtect 69.84.205.121"
      },
      {
        rule_number = 21
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "69.84.205.89/32"
        description = "Allow HTTPS from GlobalProtect 69.84.205.89"
      },
      {
        rule_number = 22
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "165.1.204.15/32"
        description = "Allow HTTPS from GlobalProtect 165.1.204.15"
      },
      {
        rule_number = 23
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "208.127.68.75/32"
        description = "Allow HTTPS from GlobalProtect 208.127.68.75"
      },
      {
        rule_number = 24
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.75.252/32"
        description = "Allow HTTPS from GlobalProtect 144.125.75.252"
      },
      {
        rule_number = 25
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.75.253/32"
        description = "Allow HTTPS from GlobalProtect 144.125.75.253"
      },
      {
        rule_number = 26
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "140.209.235.231/32"
        description = "Allow HTTPS from GlobalProtect 140.209.235.231"
      },
      {
        rule_number = 27
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "140.209.235.245/32"
        description = "Allow HTTPS from GlobalProtect 140.209.235.245"
      },
      {
        rule_number = 28
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "140.209.203.33/32"
        description = "Allow HTTPS from GlobalProtect 140.209.203.33"
      },
      {
        rule_number = 29
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "140.209.203.38/32"
        description = "Allow HTTPS from GlobalProtect 140.209.203.38"
      },
      {
        rule_number = 30
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "134.231.160.11/32"
        description = "Allow HTTPS from GlobalProtect 134.231.160.11"
      },
      {
        rule_number = 31
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "134.231.160.12/32"
        description = "Allow HTTPS from GlobalProtect 134.231.160.12"
      },
      {
        rule_number = 32
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "144.125.93.242/32"
        description = "Allow HTTPS from GlobalProtect 144.125.93.242"
      },
      {
        rule_number = 33
        rule_action = "allow"
        from_port   = 443
        to_port     = 443
        protocol    = "tcp"
        cidr_block  = "169.224.174.158/32"
        description = "Allow HTTPS from GlobalProtect 169.224.174.158"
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
      # {
      #   rule_number = 11
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.176.138/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.176.138"
      # },
      # {
      #   rule_number = 12
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.193.69/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.193.69"
      # },
      # {
      #   rule_number = 13
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.206.225/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.206.225"
      # },
      # {
      #   rule_number = 14
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.195.101/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.195.101"
      # },
      # {
      #   rule_number = 15
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.245.137/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.245.137"
      # },
      # {
      #   rule_number = 16
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.184.187/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.184.187"
      # },
      # {
      #   rule_number = 17
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "169.224.165.219/32"
      #   description = "Allow HTTPS from GlobalProtect 169.224.165.219"
      # },
      # {
      #   rule_number = 18
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.241.109/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.241.109"
      # },
      # {
      #   rule_number = 19
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.241.127/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.241.127"
      # },
      # {
      #   rule_number = 20
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.205.121/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.205.121"
      # },
      # {
      #   rule_number = 21
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.205.89/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.205.89"
      # },
      # {
      #   rule_number = 22
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "165.1.204.15/32"
      #   description = "Allow HTTPS from GlobalProtect 165.1.204.15"
      # },
      # {
      #   rule_number = 23
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "208.127.68.75/32"
      #   description = "Allow HTTPS from GlobalProtect 208.127.68.75"
      # },
      # {
      #   rule_number = 24
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.75.252/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.75.252"
      # },
      # {
      #   rule_number = 25
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.75.253/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.75.253"
      # },
      # {
      #   rule_number = 26
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.235.231/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.235.231"
      # },
      # {
      #   rule_number = 27
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.235.245/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.235.245"
      # },
      # {
      #   rule_number = 28
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.203.33/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.203.33"
      # },
      # {
      #   rule_number = 29
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.203.38/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.203.38"
      # },
      # {
      #   rule_number = 30
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "134.231.160.11/32"
      #   description = "Allow HTTPS from GlobalProtect 134.231.160.11"
      # },
      # {
      #   rule_number = 31
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "134.231.160.12/32"
      #   description = "Allow HTTPS from GlobalProtect 134.231.160.12"
      # },
      # {
      #   rule_number = 32
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.93.242/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.93.242"
      # },
      # {
      #   rule_number = 33
      #   rule_action = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "169.224.174.158/32"
      #   description = "Allow HTTPS from GlobalProtect 169.224.174.158"
      # },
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
      # {
      #   rule_no     = 11
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.176.138/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.176.138"
      # },
      # {
      #   rule_no     = 12
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.193.69/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.193.69"
      # },
      # {
      #   rule_no     = 13
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.206.225/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.206.225"
      # },
      # {
      #   rule_no     = 14
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.195.101/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.195.101"
      # },
      # {
      #   rule_no     = 15
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.245.137/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.245.137"
      # },
      # {
      #   rule_no     = 16
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.184.187/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.184.187"
      # },
      # {
      #   rule_no     = 17
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "169.224.165.219/32"
      #   description = "Allow HTTPS from GlobalProtect 169.224.165.219"
      # },
      # {
      #   rule_no     = 18
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.241.109/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.241.109"
      # },
      # {
      #   rule_no     = 19
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.241.127/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.241.127"
      # },
      # {
      #   rule_no     = 20
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.205.121/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.205.121"
      # },
      # {
      #   rule_no     = 21
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "69.84.205.89/32"
      #   description = "Allow HTTPS from GlobalProtect 69.84.205.89"
      # },
      # {
      #   rule_no     = 22
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "165.1.204.15/32"
      #   description = "Allow HTTPS from GlobalProtect 165.1.204.15"
      # },
      # {
      #   rule_no     = 23
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "208.127.68.75/32"
      #   description = "Allow HTTPS from GlobalProtect 208.127.68.75"
      # },
      # {
      #   rule_no     = 24
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.75.252/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.75.252"
      # },
      # {
      #   rule_no     = 25
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.75.253/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.75.253"
      # },
      # {
      #   rule_no     = 26
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.235.231/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.235.231"
      # },
      # {
      #   rule_no     = 27
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.235.245/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.235.245"
      # },
      # {
      #   rule_no     = 28
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.203.33/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.203.33"
      # },
      # {
      #   rule_no     = 29
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "140.209.203.38/32"
      #   description = "Allow HTTPS from GlobalProtect 140.209.203.38"
      # },
      # {
      #   rule_no     = 30
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "134.231.160.11/32"
      #   description = "Allow HTTPS from GlobalProtect 134.231.160.11"
      # },
      # {
      #   rule_no     = 31
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "134.231.160.12/32"
      #   description = "Allow HTTPS from GlobalProtect 134.231.160.12"
      # },
      # {
      #   rule_no     = 32
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "144.125.93.242/32"
      #   description = "Allow HTTPS from GlobalProtect 144.125.93.242"
      # },
      # {
      #   rule_no     = 33
      #   action      = "allow"
      #   from_port   = 443
      #   to_port     = 443
      #   protocol    = "tcp"
      #   cidr_block  = "169.224.174.158/32"
      #   description = "Allow HTTPS from GlobalProtect 169.224.174.158"
      # },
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
