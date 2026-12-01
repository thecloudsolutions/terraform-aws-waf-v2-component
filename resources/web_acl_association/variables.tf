variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "resource_arn" {
  type        = string
  description = "(Required) The Amazon Resource Name (ARN) of the resource to associate with the web ACL. This must be an ARN of an Application Load Balancer, an Amazon API Gateway stage (REST only, HTTP is unsupported), an Amazon Cognito User Pool, an Amazon AppSync GraphQL API, an Amazon App Runner service, or an Amazon Verified Access instance."
}

variable "web_acl_arn" {
  type        = string
  description = "(Required) The Amazon Resource Name (ARN) of the Web ACL that you want to associate with the resource."
}

variable "timeouts" {
  type = object({
    create = optional(string)
    # Default 5 minutes
  })
  default     = null
  description = "(Optional) Timeouts for the service."
}
