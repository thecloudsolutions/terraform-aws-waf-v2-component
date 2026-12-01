output "id" {
  value       = aws_wafv2_web_acl_association.this.id
  description = "The ID of the Web ACL association, consisting of the Web ACL ARN and associated resource ARN separated by a comma."
}
