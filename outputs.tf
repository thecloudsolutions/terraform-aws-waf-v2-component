output "waf_v2_ip_set_arns" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].ip_set_arns }
  description = "ARNs of the WAFv2 IP sets."
}

output "waf_v2_ip_set_ids" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].ip_set_ids }
  description = "IDs of the WAFv2 IP sets."
}

output "waf_v2_ip_set_lock_tokens" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].ip_set_lock_tokens }
  description = "Optimistic locking tokens of the WAFv2 IP sets."
}

output "waf_v2_ip_set_tags_all" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].ip_set_tags_all }
  description = "Maps of tags assigned to the IP sets, including those inherited from the provider default_tags configuration block."
}

output "waf_v2_regex_pattern_set_arns" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].regex_pattern_set_arns }
  description = "ARNs of the WAFv2 regex pattern sets."
}

output "waf_v2_regex_pattern_set_ids" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].regex_pattern_set_ids }
  description = "IDs of the WAFv2 regex pattern sets."
}

output "waf_v2_regex_pattern_set_lock_tokens" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].regex_pattern_set_lock_tokens }
  description = "Optimistic locking tokens of the WAFv2 regex pattern sets."
}

output "waf_v2_regex_pattern_set_tags_all" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].regex_pattern_set_tags_all }
  description = "Maps of tags assigned to the regex pattern sets, including those inherited from the provider default_tags configuration block."
}

output "waf_v2_web_acl_application_integration_urls" {
  value       = { for web_acl in keys(module.waf_v2) : web_acl => module.waf_v2[web_acl].web_acl_application_integration_url }
  description = "The URL to use in SDK integrations with managed rule groups."
}

output "waf_v2_web_acl_arns" {
  value       = { for web_acl in keys(module.waf_v2) : web_acl => module.waf_v2[web_acl].web_acl_arn }
  description = "The ARN of the WAF WebACL."
}

output "waf_v2_web_acl_capacities" {
  value       = { for web_acl in keys(module.waf_v2) : web_acl => module.waf_v2[web_acl].web_acl_capacity }
  description = "Web ACL capacity units (WCUs) currently being used by this web ACL."
}

output "waf_v2_web_acl_ids" {
  value       = { for web_acl in keys(module.waf_v2) : web_acl => module.waf_v2[web_acl].web_acl_id }
  description = "The ID of the WAF WebACL."
}

output "waf_v2_web_acl_lock_tokens" {
  value       = { for web_acl in keys(module.waf_v2) : web_acl => module.waf_v2[web_acl].web_acl_lock_token }
  description = "Optimistic locking tokens of the WAF WebACLs."
}

output "waf_v2_web_acl_names" {
  value       = { for web_acl in keys(module.waf_v2) : web_acl => module.waf_v2[web_acl].web_acl_name }
  description = "Names of the WAF WebACLs."
}

output "waf_v2_web_acl_tags_all" {
  value       = { for web_acl in keys(module.waf_v2) : web_acl => module.waf_v2[web_acl].web_acl_tags_all }
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}

output "waf_v2_web_acl_association_ids" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].web_acl_association_ids }
  description = "Maps of Web ACL association IDs."
}

output "waf_v2_web_acl_logging_configuration_ids" {
  value       = { for waf_v2 in keys(module.waf_v2) : waf_v2 => module.waf_v2[waf_v2].web_acl_logging_configuration_id }
  description = "ARNs of the Web ACLs with logging configured."
}
