variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Friendly description of the regex pattern set."
}

variable "name" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Friendly name of the regex pattern set. Conflicts with name_prefix."
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Prefix used to create a unique regex pattern set name. Conflicts with name."
}

variable "regular_expression" {
  type = set(object({
    regex_string = string
    # (Required) Regular expression pattern for AWS WAF to match.
  }))
  default     = null
  description = "(Optional) Regular expression patterns that AWS WAF searches for."
}

variable "scope" {
  type        = string
  description = "(Required, Forces new resource) Specifies whether the regex pattern set is for a CloudFront distribution or a regional application. Valid values are CLOUDFRONT or REGIONAL. CloudFront regex pattern sets must use us-east-1."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) Map of tags to assign to the resource."
}
