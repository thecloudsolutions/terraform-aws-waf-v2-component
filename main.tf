module "waf_v2" {
  source = "./module"

  for_each = var.waf_v2_map

  web_acl                       = lookup(each.value, "web_acl", null)
  web_acl_associations          = lookup(each.value, "web_acl_associations", null)
  web_acl_logging_configuration = lookup(each.value, "web_acl_logging_configuration", null)
  ip_sets                       = lookup(each.value, "ip_sets", {})
  regex_pattern_sets            = lookup(each.value, "regex_pattern_sets", {})
}
