# DummyVPC ID
data "aws_vpc" "dummy_vpcid" {
  tags = {
    Name = var.dummy_vpc_name
  }
  depends_on = [
    aws_vpc.dummy
  ]
}

# Parent External DNS Zone
data "aws_route53_zone" "selected_parent_public" {
  name         = local.r53_domain
  private_zone = false
}

# Parent Internal DNS Zone
data "aws_route53_zone" "selected_parent_private" {
  name         = local.r53_domain_itld
  private_zone = true
}

# External DNS Zone
data "aws_route53_zone" "selected" {
  name         = local.r53_full_domain
  private_zone = false
  depends_on = [
    #  aws_route53_zone.private_zone,
    aws_route53_zone.public_zone
  ]
}

# Internal DNS Zone
data "aws_route53_zone" "int_selected" {
  name         = local.r53_full_domain_itld
  private_zone = true
  depends_on = [
    aws_route53_zone.private_zone,
    #aws_route53_zone.public_zone
  ]
}
