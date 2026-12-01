output "ip_set_arns" {
  value       = { for ip_set in keys(module.ip_set) : ip_set => module.ip_set[ip_set].arn }
  description = "ARNs of the WAFv2 IP sets."
}

output "ip_set_ids" {
  value       = { for ip_set in keys(module.ip_set) : ip_set => module.ip_set[ip_set].id }
  description = "IDs of the WAFv2 IP sets."
}

output "ip_set_lock_tokens" {
  value       = { for ip_set in keys(module.ip_set) : ip_set => module.ip_set[ip_set].lock_token }
  description = "Optimistic locking tokens of the WAFv2 IP sets."
}

output "ip_set_tags_all" {
  value       = { for ip_set in keys(module.ip_set) : ip_set => module.ip_set[ip_set].tags_all }
  description = "Maps of tags assigned to the IP sets, including those inherited from the provider default_tags configuration block."
}

output "regex_pattern_set_arns" {
  value       = { for regex_pattern_set in keys(module.regex_pattern_set) : regex_pattern_set => module.regex_pattern_set[regex_pattern_set].arn }
  description = "ARNs of the WAFv2 regex pattern sets."
}

output "regex_pattern_set_ids" {
  value       = { for regex_pattern_set in keys(module.regex_pattern_set) : regex_pattern_set => module.regex_pattern_set[regex_pattern_set].id }
  description = "IDs of the WAFv2 regex pattern sets."
}

output "regex_pattern_set_lock_tokens" {
  value       = { for regex_pattern_set in keys(module.regex_pattern_set) : regex_pattern_set => module.regex_pattern_set[regex_pattern_set].lock_token }
  description = "Optimistic locking tokens of the WAFv2 regex pattern sets."
}

output "regex_pattern_set_tags_all" {
  value       = { for regex_pattern_set in keys(module.regex_pattern_set) : regex_pattern_set => module.regex_pattern_set[regex_pattern_set].tags_all }
  description = "Maps of tags assigned to the regex pattern sets, including those inherited from the provider default_tags configuration block."
}

output "web_acl_application_integration_url" {
  value       = var.web_acl != null ? module.web_acl[0].application_integration_url : null
  description = "The URL to use in SDK integrations with managed rule groups."
}

output "web_acl_arn" {
  value       = var.web_acl != null ? module.web_acl[0].arn : null
  description = "The ARN of the WAF WebACL."
}

output "web_acl_capacity" {
  value       = var.web_acl != null ? module.web_acl[0].capacity : null
  description = "Web ACL capacity units (WCUs) currently being used by this web ACL."
}

output "web_acl_id" {
  value       = var.web_acl != null ? module.web_acl[0].id : null
  description = "The ID of the WAF WebACL."
}

output "web_acl_lock_token" {
  value       = var.web_acl != null ? module.web_acl[0].lock_token : null
  description = "A token used for optimistic locking."
}

output "web_acl_name" {
  value       = var.web_acl != null ? module.web_acl[0].name : null
  description = "The name of the WAF WebACL."
}

output "web_acl_tags_all" {
  value       = var.web_acl != null ? module.web_acl[0].tags_all : null
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "web_acl_association_ids" {
  value       = { for association in keys(module.web_acl_association) : association => module.web_acl_association[association].id }
  description = "IDs of the Web ACL associations."
}

output "web_acl_logging_configuration_id" {
  value       = var.web_acl_logging_configuration != null ? module.web_acl_logging_configuration[0].id : null
  description = "ARN of the Web ACL with logging configured."
}
