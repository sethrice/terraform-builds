variable "create_vpc" {
  description = "Controls if VPC should be created (it affects almost all resources)"
  default     = true
}

# CIDR and all Subnets compiled using locals in main.tf based on variable values for
# each octet. Octet values are chosen based on the region, and AWS OU.

variable "primary_cidr_block" {
  description = "Primary CIDR block for the VPC"
  default = {
    us-east-1 = "23",
    us-east-2 = "23",
    us-west-2 = "23",
  }
}
variable "secondary_cidr_block" {
  description = "Primary CIDR block for the VPC"
  default = {
    us-east-1 = "24",
    us-east-2 = "24",
    us-west-2 = "24",
  }
}

# First Octet value - '${var.first_octet[var.region]}.x.x.x/y'
variable "first_octet" {
  description = "First octet for networks - probably always 10"
  default = {
    us-east-1 = "10",
    us-east-2 = "10",
    us-west-2 = "10",
  }
}

# Second Octet Value - 'x.${var.second_octet[var.environment]}.x.x/y'
variable "second_octet" {
  description = "Second octet for networks - based on AWS OU (Environment)"
  default = {
    sandbox                = "0",
    development            = "30",
    qa                     = "60",
    staging                = "90",
    datascience            = "120",
    other                  = "130",
    production             = "160",
    syssvcs                = "180",
    security               = "190",
    root                   = "200",
  }
}

##################################################################
# Third Octet Value - 'x.x.${var.third_octet[var.region]}.x/y'
# DO NOT EDIT THIS HERE - EDIT IN ENVIRONMENT SPECIFIC tfvars FILE
variable "public_third_octet" {
  description = "Public Third octet for networks - based on region"
  default = {
    us-east-1 = "0",
    us-east-2 = "0",
    us-west-2 = "0",
  }
}
# Third Octet Value - 'x.x.${var.third_octet[var.region]}.x/y'
# DO NOT EDIT THIS HERE - EDIT IN ENVIRONMENT SPECIFIC tfvars FILE
variable "private_third_octet" {
  description = "Private Third octet for networks - based on region"
  default = {
    us-east-1 = "10",
    us-east-2 = "10",
    us-west-2 = "10",
  }
}
##################################################################

# VPC CIDR Subnet Bit Value - 'x.x.x.x/${var.cidr[var.region]}'
variable "cidr" {
  description = "VPC cidr block based on region"
  default = {
    us-east-1 = "18",
    us-east-2 = "18",
    us-west-2 = "18",
  }
}

variable "instance_tenancy" {
  description = "A tenancy option for instances launched into the VPC"
  default     = "default"
}

# Public Subnet Value - 'x.x.${var.public_subnets[var.region]}'
variable "public_subnets" {
  description = "A list of public subnets inside the VPC"
  default = {
    us-east-1 = ["0.0/26", "0.64/26", "0.128/26"],
    us-east-2 = ["1.0/26", "1.64/26", "1.128/26"],
    us-west-2 = ["3.0/26", "3.64/26", "3.128/26"],
  }
}

# Private Subnet Value - 'x.x.${var.private_subnets[var.region]}'
variable "private_subnets" {
  description = "A list of private subnets inside the VPC"
  default = {
    us-east-1 = ["10.0/26", "10.64/26", "10.128/26"],
    us-east-2 = ["11.0/26", "11.64/26", "11.128/26"],
    us-west-2 = ["13.0/26", "13.64/26", "13.128/26"],
  }
}

# Region Value since not all regions have the same zones - 'var.azs[var.region]'
variable "azs" {
  description = "A list of availability zones in the region"
  #default     = ["b", "a", "c"]
  #default     = ["us-east-2b", "us-east-2a", "us-east-2c"]
  default = {
    us-east-1 = ["b", "a", "c"],
    us-east-2 = ["b", "a", "c"],
    us-west-2 = ["b", "a", "c"],
  }
}

variable "enable_dns_hostnames" {
  description = "Should be true to enable DNS hostnames in the VPC"
  default     = true
}

variable "enable_dns_support" {
  description = "Should be true to enable DNS support in the VPC"
  default     = true
}

variable "enable_nat_gateway" {
  description = "Should be true if you want to provision one NAT Gateway per subnet (default behavior), a Single NAT Gateway, or one NAT Gateway per availability zone"
  default     = true
}

variable "single_nat_gateway" {
  description = "Should be true if you want to provision a single shared NAT Gateway across all of your private networks"
  default     = true
}

variable "one_nat_gateway_per_az" {
  description = "should be true if you want to provision one NAT Gateway per availability zone"
  default     = false
}

variable "reuse_nat_ips" {
  description = "Should be true if you don't want EIPs to be created for your NAT Gateways and will instead pass them in via the 'external_nat_ip_ids' variable"
  default     = false
}

variable "external_nat_ip_ids" {
  description = "List of EIP IDs to be assigned to the NAT Gateways (used in combination with reuse_nat_ips)"
  type        = list(string)
  default     = []
}

variable "map_public_ip_on_launch" {
  description = "Should be false if you do not want to auto-assign public IP on launch"
  default     = true
}

variable "enable_vpn_gateway" {
  description = "Should be true if you want to create a new VPN Gateway resource and attach it to the VPC"
  default     = false
}

variable "vpn_gateway_id" {
  description = "ID of VPN Gateway to attach to the VPC"
  default     = ""
}

variable "propagate_private_route_tables_vgw" {
  description = "Should be true if you want route table propagation"
  default     = false
}

variable "propagate_public_route_tables_vgw" {
  description = "Should be true if you want route table propagation"
  default     = false
}

variable "tags" {
  description = "A map of tags to add to all resources"
  default     = {}
}

variable "vpc_tags" {
  description = "Additional tags for the VPC"
  default     = {}
}

variable "public_subnet_tags" {
  description = "Additional tags for the public subnets"
  default     = {}
}

variable "private_subnet_tags" {
  description = "Additional tags for the private subnets"
  default     = {}
}

variable "default_route_table_tags" {
  description = "Additional tags for the default route table"
  default     = {}
}

variable "public_route_table_tags" {
  description = "Additional tags for the public route tables"
  default     = {}
}

variable "private_route_table_tags" {
  description = "Additional tags for the private route tables"
  default     = {}
}

variable "dhcp_options_tags" {
  description = "Additional tags for the DHCP option set"
  default     = {}
}

variable "enable_dhcp_options" {
  description = "Should be true if you want to specify a DHCP options set with a custom domain name, DNS servers, NTP servers, netbios servers, and/or netbios server type"
  default     = false
}

variable "dhcp_options_domain_name" {
  description = "Specifies DNS name for DHCP options set"
  default     = ""
}

variable "dhcp_options_domain_name_servers" {
  description = "Specify a list of DNS server addresses for DHCP options set, default to AWS provided"
  type        = list(string)
  default     = ["AmazonProvidedDNS"]
}

variable "dhcp_options_ntp_servers" {
  description = "Specify a list of NTP servers for DHCP options set"
  type        = list(string)
  default     = []
}

variable "dhcp_options_netbios_name_servers" {
  description = "Specify a list of netbios servers for DHCP options set"
  type        = list(string)
  default     = []
}

variable "dhcp_options_netbios_node_type" {
  description = "Specify netbios node_type for DHCP options set"
  default     = ""
}

variable "manage_default_vpc" {
  description = "Should be true to adopt and manage Default VPC"
  default     = false
}

variable "default_vpc_name" {
  description = "Name to be used on the Default VPC"
  default     = ""
}

variable "default_vpc_enable_dns_support" {
  description = "Should be true to enable DNS support in the Default VPC"
  default     = true
}

variable "default_vpc_enable_dns_hostnames" {
  description = "Should be true to enable DNS hostnames in the Default VPC"
  default     = false
}

variable "default_vpc_tags" {
  description = "Additional tags for the Default VPC"
  default     = {}
}

variable "transit_gateway_parent" {
  #(default:true) All Management VPCs are TGW Parents for their own account. But also sometimes other child aws accounts as well.
  default = true
}
variable "transit_gateway_child" {
  #(default:false) not all Management VPCs are TGW children. They have to have a parent TGW they are peered with in another parent AWS account.
  default = false
}
variable "transit_gateway_parent_acct" {
  default = "sandbox-seth"
}
