# VPC
data "aws_vpc" "selected" {
  id = module.vpc.vpc_id
  depends_on = [
    module.vpc
  ]
  filter {
    name   = "tag:Region"
    values = [var.region]
  }
  provider = aws.child-account
}

# Subnets
# data "aws_subnet" "private_0" {
#   filter {
#     name   = "tag:Name"
#     values = ["mgmt-VPC-private-${var.region}a"]
#   }
#   depends_on = [
#     module.vpc.private_0
#   ]
#   provider = aws.child-account
# }
# data "aws_subnet" "private_1" {
#   filter {
#     name   = "tag:Name"
#     values = ["mgmt-VPC-private-${var.region}b"]
#   }
#   depends_on = [
#     module.vpc.private_1
#   ]
#   provider = aws.child-account
# }
# data "aws_subnet" "private_2" {
#   filter {
#     name   = "tag:Name"
#     values = ["mgmt-VPC-private-${var.region}c"]
#   }
#   depends_on = [
#     module.vpc.private_2
#   ]
#   provider = aws.child-account
# }
# data "aws_subnet" "public_0" {
#   filter {
#     name   = "tag:Name"
#     values = ["mgmt-VPC-public-${var.region}a"]
#   }
#   depends_on = [
#     module.vpc.public_0
#   ]
#   provider = aws.child-account
# }
# data "aws_subnet" "public_1" {
#   filter {
#     name   = "tag:Name"
#     values = ["mgmt-VPC-public-${var.region}b"]
#   }
#   depends_on = [
#     module.vpc.public_1
#   ]
#   provider = aws.child-account
# }
# data "aws_subnet" "public_2" {
#   filter {
#     name   = "tag:Name"
#     values = ["mgmt-VPC-public-${var.region}c"]
#   }
#   depends_on = [
#     module.vpc.public_2
#   ]
#   provider = aws.child-account
# }
