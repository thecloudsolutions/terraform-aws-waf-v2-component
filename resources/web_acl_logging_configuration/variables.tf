variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "log_destination_configs" {
  type        = set(string)
  description = "(Required, Forces new resource) ARNs of the CloudWatch Logs log group, S3 bucket or Kinesis Data Firehose delivery stream receiving the logs. Destination names must start with aws-waf-logs-."
}

variable "logging_filter" {
  type = object({
    default_behavior = string
    # (Required) Default handling for unmatched logs. Valid values are KEEP or DROP.

    filter = set(object({
      behavior = string
      # (Required) Handling for matching logs. Valid values are KEEP or DROP.
      requirement = string
      # (Required) Whether all or any conditions must match. Valid values are MEETS_ALL or MEETS_ANY.

      condition = set(object({
        action_condition = optional(object({
          action = string
          # (Required) Action to match. Valid values are ALLOW, BLOCK, COUNT, CAPTCHA, CHALLENGE or EXCLUDED_AS_COUNT.
        }))

        label_name_condition = optional(object({
          label_name = string
          # (Required) Fully qualified label name to match.
        }))
      }))
      # (Required) Conditions for the filter. Specify one action_condition or label_name_condition in each condition.
    }))
    # (Required) Filters to apply to the logs.
  })
  default     = null
  description = "(Optional) Configuration for keeping or dropping web request logs based on rule actions and labels."
}

variable "redacted_fields" {
  type = list(object({
    method       = optional(object({}))
    query_string = optional(object({}))
    single_header = optional(object({
      name = string
      # (Required) Name of the header to redact, in lowercase.
    }))
    uri_path = optional(object({}))
  }))
  default     = null
  description = "(Optional) Parts of the request to exclude from logs. Supports up to 100 entries. Specify exactly one of method, query_string, single_header or uri_path in each entry."
}

variable "resource_arn" {
  type        = string
  description = "(Required, Forces new resource) ARN of the Web ACL whose requests will be logged."
}
