resource "aws_wafv2_ip_set" "this" {
  region             = var.region
  addresses          = var.addresses
  description        = var.description
  ip_address_version = var.ip_address_version
  name               = var.name
  name_prefix        = var.name_prefix
  scope              = var.scope

  tags = var.tags
}
