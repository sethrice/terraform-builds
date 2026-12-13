locals {
  vpc_security_groups = {
    ingress_with_cidr_blocks = [
    ]
    egress_with_cidr_blocks = [
      {
        rule        = "all-all"
        description = "Outbound to the Universe"
        cidr_blocks = "0.0.0.0/0"
      },
    ]
  }
}
