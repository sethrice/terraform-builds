#####################
# R53 Parent Zones

# External DNS Zone
data "aws_route53_zone" "parent_selected" {
  name         = local.parentdn
  private_zone = false
  depends_on = [
    aws_route53_zone.acct_private_zone,
    aws_route53_zone.acct_public_zone,
  ]
  provider = aws.parent-account
}

output "parent_selected" {
  value = data.aws_route53_zone.parent_selected.name
}

# # Internal DNS Zone
# data "aws_route53_zone" "parent_int_selected" {
#   name         = "int-${local.parentdn}"
#   private_zone = true
#   depends_on = [
#     aws_route53_zone.acct_private_zone,
#     aws_route53_zone.acct_public_zone
#   ]
#   provider = aws.parent-account
# }

resource "aws_route53_record" "parent_public_zone_ns" {
  zone_id  = data.aws_route53_zone.parent_selected.zone_id
  name     = local.acctdn
  type     = "NS"
  ttl      = "30"
  records  = aws_route53_zone.acct_public_zone.name_servers
  provider = aws.parent-account
}

# resource "aws_route53_record" "parent_private_zone_ns" {
#   zone_id  = data.aws_route53_zone.parent_selected.zone_id
#   name     = "int-${local.acctdn}"
#   type     = "NS"
#   ttl      = "30"
#   records  = aws_route53_zone.acct_private_zone.name_servers
#   provider = aws.parent-account
# }
