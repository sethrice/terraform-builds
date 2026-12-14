# DummyVPC ID
data "aws_vpc" "dummy_vpcid" {
  tags = {
    Name = var.dummy_vpc_name
  }
  depends_on = [
    aws_vpc.dummy
  ]
}

# Internal DNS Zone
data "aws_route53_zone" "int_selected" {
  name         = local.r53_full_domain_itld
  private_zone = true
  depends_on = [
    aws_route53_zone.private_zone,
  ]
}