output "arn" {
  value       = aws_wafv2_ip_set.this.arn
  description = "The ARN of the WAFv2 IP set."
}

output "id" {
  value       = aws_wafv2_ip_set.this.id
  description = "The ID of the WAFv2 IP set."
}

output "lock_token" {
  value       = aws_wafv2_ip_set.this.lock_token
  description = "A token used for optimistic locking."
}

output "tags_all" {
  value       = aws_wafv2_ip_set.this.tags_all
  description = "Map of tags assigned to the resource, including those inherited from the provider default_tags configuration block."
}
