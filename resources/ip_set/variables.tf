variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "addresses" {
  type        = set(string)
  default     = null
  description = "(Optional) Set of IP addresses and address ranges in CIDR notation."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) Friendly description of the IP set."
}

variable "ip_address_version" {
  type        = string
  description = "(Required, Forces new resource) IP address version. Valid values are IPV4 or IPV6."
}

variable "name" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Friendly name of the IP set. Conflicts with name_prefix."
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Prefix used to create a unique IP set name. Conflicts with name."
}

variable "scope" {
  type        = string
  description = "(Required, Forces new resource) Specifies whether the IP set is for a CloudFront distribution or a regional application. Valid values are CLOUDFRONT or REGIONAL."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) Map of tags to assign to the resource."
}
