resource "aws_wafv2_web_acl_association" "this" {
  region       = var.region
  resource_arn = var.resource_arn
  web_acl_arn  = var.web_acl_arn

  dynamic "timeouts" {
    for_each = var.timeouts != null ? [var.timeouts] : []
    content {
      create = lookup(timeouts.value, "create", null)
    }
  }
}
