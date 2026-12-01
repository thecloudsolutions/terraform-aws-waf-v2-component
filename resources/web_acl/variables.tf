variable "region" {
  type        = string
  default     = null
  description = "(Optional) Region where this resource will be managed. Defaults to the Region set in the provider configuration."
}

variable "association_config" {
  type = object({
    request_body = optional(object({
      # (Optional) Customizes the request body that your protected resource forward to AWS WAF for inspection.

      api_gateway = optional(object({
        # (Optional) Customizes the request body that your protected Amazon API Gateway REST APIs forward to AWS WAF for inspection. Applicable only when scope is set to REGIONAL.
        default_size_inspection_limit = string
        # (Required) Specifies the maximum size of the web request body component that an associated Amazon API Gateway REST APIs should send to AWS WAF for inspection. This applies to statements in the web ACL that inspect the body or JSON body. Valid values are KB_16, KB_32, KB_48 and KB_64.
      }))

      app_runner_service = optional(object({
        # (Optional) Customizes the request body that your protected Amazon App Runner services forward to AWS WAF for inspection. Applicable only when scope is set to REGIONAL.
        default_size_inspection_limit = string
        # (Required) Specifies the maximum size of the web request body component that an associated Amazon App Runner services should send to AWS WAF for inspection. This applies to statements in the web ACL that inspect the body or JSON body. Valid values are KB_16, KB_32, KB_48 and KB_64.
      }))

      cloudfront = optional(object({
        # (Optional) Customizes the request body that your protected Amazon CloudFront distributions forward to AWS WAF for inspection. Applicable only when scope is set to CLOUDFRONT.
        default_size_inspection_limit = string
        # (Required) Specifies the maximum size of the web request body component that an associated Amazon CloudFront distribution should send to AWS WAF for inspection. This applies to statements in the web ACL that inspect the body or JSON body. Valid values are KB_16, KB_32, KB_48 and KB_64.
      }))

      cognito_user_pool = optional(object({
        # (Optional) Customizes the request body that your protected Amazon Cognito user pools forward to AWS WAF for inspection. Applicable only when scope is set to REGIONAL.
        default_size_inspection_limit = string
        # (Required) Specifies the maximum size of the web request body component that an associated Amazon Cognito user pools should send to AWS WAF for inspection. This applies to statements in the web ACL that inspect the body or JSON body. Valid values are KB_16, KB_32, KB_48 and KB_64.
      }))

      verified_access_instance = optional(object({
        # (Optional) Customizes the request body that your protected Verified Access instances forward to AWS WAF for inspection. Applicable only when scope is set to REGIONAL.
        default_size_inspection_limit = string
        # (Required) Specifies the maximum size of the web request body component that an associated Verified Access instance should send to AWS WAF for inspection. This applies to statements in the web ACL that inspect the body or JSON body. Valid values are KB_16, KB_32, KB_48 and KB_64.
      }))
    }))
  })
  default     = null
  description = "(Optional) Specifies custom configurations for the associations between the web ACL and protected resources."
}

variable "captcha_config" {
  type = object({
    immunity_time_property = optional(object({
      # (Optional) Defines custom immunity time.
      immunity_time = optional(number)
      # (Optional) The amount of time, in seconds, that a CAPTCHA or challenge timestamp is considered valid by AWS WAF. The default setting is 300.
    }))
  })
  default     = null
  description = "(Optional) Specifies how AWS WAF should handle CAPTCHA evaluations on the ACL level (used by AWS Bot Control)."
}

variable "challenge_config" {
  type = object({
    immunity_time_property = optional(object({
      # (Optional) Defines custom immunity time.
      immunity_time = optional(number)
      # (Optional) The amount of time, in seconds, that a CAPTCHA or challenge timestamp is considered valid by AWS WAF. The default setting is 300.
    }))
  })
  default     = null
  description = "(Optional) Specifies how AWS WAF should handle challenge evaluations on the ACL level (used by AWS Bot Control)."
}

variable "custom_response_body" {
  type = set(object({
    key = string
    # (Required) Unique key identifying the custom response body. This is referenced by the custom_response_body_key argument in the custom_response block.
    content = string
    # (Required) Payload of the custom response.
    content_type = string
    # (Required) Type of content in the payload that you are defining in the content argument. Valid values are TEXT_PLAIN, TEXT_HTML, or APPLICATION_JSON.
  }))
  default     = []
  description = "(Optional) Defines custom response bodies that can be referenced by custom_response actions."
}

variable "data_protection_config" {
  type = object({
    data_protection = optional(list(object({
      action = string
      # (Required) Protection action. Valid values are SUBSTITUTION and HASH.
      exclude_rate_based_details = optional(bool)
      # (Optional) Whether to exclude rate-based rule details from protected data.
      exclude_rule_match_details = optional(bool)
      # (Optional) Whether to exclude rule-match details from protected data.

      field = object({
        field_keys = optional(list(string))
        # (Optional) Keys within the selected request component to protect.
        field_type = string
        # (Required) Web request component type to protect.
      })
    })))
  })
  default     = null
  description = "(Optional) Data protection to apply to web request data for the web ACL."
}

variable "default_action" {
  type = object({

    allow = optional(object({
      # (Optional) Specifies the custom response bodies that are used for successful responses from the web ACL.

      custom_request_handling = optional(object({
        # (Optional) Defines custom handling for the web request.

        insert_header = list(object({
          # (Required) The insert_header blocks used to define HTTP headers added to the request. 
          name = optional(string)
          # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
          value = optional(string)
          # (Optional) Value of the custom header.
        }))
      }))
    }))

    block = optional(object({
      # (Optional) Specifies the custom response bodies that are used for blocked responses from the web ACL.

      custom_response = optional(object({
        # (Optional) Defines a custom response for the web request. 
        custom_response_body_key = optional(string)
        # (Optional) References the response body that you want AWS WAF to return to the web request client. This must reference a key defined in a custom_response_body block of this resource.
        response_code = number
        # (Required) The HTTP status code to return to the client.

        response_header = optional(list(object({
          # (Required) The insert_header blocks used to define HTTP headers added to the response. 
          name = string
          # (Optional) Name of the custom header. For custom response header insertion, when AWS WAF inserts the header into the response, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the response.
          value = string
          # (Optional) Value of the custom header.
        })))
      }))
    }))
  })
  description = "(Required) Action to perform if none of the rules contained in the WebACL match."
}

variable "description" {
  type        = string
  default     = null
  description = "(Optional) A description of the web ACL."
}

variable "name" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Friendly name of the WebACL. Conflicts with name_prefix."
}

variable "name_prefix" {
  type        = string
  default     = null
  description = "(Optional, Forces new resource) Prefix used to create a unique WebACL name. Conflicts with name."
}

variable "rule" {
  type = list(object({
    action = optional(object({
      # (Optional) Action that AWS WAF should take on a web request when it matches the rule's statement. This is used only for rules whose statements do not reference a rule group
      allow = optional(object({
        # (Optional) Instructs AWS WAF to allow the web request.
        custom_request_handling = optional(object({
          # (Optional) Defines custom handling for the web request.
          insert_header = list(object({
            # (Required) The insert_header blocks used to define HTTP headers added to the request. 
            name = optional(string)
            # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
            value = optional(string)
            # (Optional) Value of the custom header.
          }))
        }))
      }))

      block = optional(object({
        # (Optional) Instructs AWS WAF to block the web request. See block below for details.
        custom_response = optional(object({
          # (Optional) Defines a custom response for the web request. 
          custom_response_body_key = optional(string)
          # (Optional) References the response body that you want AWS WAF to return to the web request client. This must reference a key defined in a custom_response_body block of this resource.
          response_code = number
          # (Required) The HTTP status code to return to the client.

          response_header = optional(list(object({
            # (Required) The insert_header blocks used to define HTTP headers added to the response. 
            name = optional(string)
            # (Optional) Name of the custom header. For custom response header insertion, when AWS WAF inserts the header into the response, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the response.
            value = optional(string)
            # (Optional) Value of the custom header.
          })))
        }))
      }))

      captcha = optional(object({
        # (Optional) Instructs AWS WAF to run a Captcha check against the web request.
        custom_request_handling = optional(object({
          # (Optional) Defines custom handling for the web request.
          insert_header = list(object({
            # (Required) The insert_header blocks used to define HTTP headers added to the request. 
            name = optional(string)
            # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
            value = optional(string)
            # (Optional) Value of the custom header.
          }))
        }))
      }))

      challenge = optional(object({
        # (Optional) Instructs AWS WAF to run a Challenge check against the web request.
        custom_request_handling = optional(object({
          # (Optional) Defines custom handling for the web request.
          insert_header = list(object({
            # (Required) The insert_header blocks used to define HTTP headers added to the request. 
            name = optional(string)
            # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
            value = optional(string)
            # (Optional) Value of the custom header.
          }))
        }))
      }))

      count = optional(object({
        # (Optional) Instructs AWS WAF to count the web request and allow it.
        custom_request_handling = optional(object({
          # (Optional) Defines custom handling for the web request.
          insert_header = list(object({
            # (Required) The insert_header blocks used to define HTTP headers added to the request. 
            name = optional(string)
            # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
            value = optional(string)
            # (Optional) Value of the custom header.
          }))
        }))
      }))
    }))

    captcha_config = optional(object({
      # (Optional) Defines custom immunity time.
      immunity_time_property = optional(object({
        # (Optional) Defines custom immunity time.
        immunity_time = optional(number)
        # (Optional) The amount of time, in seconds, that a CAPTCHA or challenge timestamp is considered valid by AWS WAF. The default setting is 300.
      }))
    }))

    challenge_config = optional(object({
      immunity_time_property = optional(object({
        immunity_time = optional(number)
      }))
    }))

    name = string
    # (Required) Friendly name of the rule.
    override_action = optional(object({
      # (Optional) Override action to apply to the rules in a rule group. Used only for rule statements that reference a rule group, like rule_group_reference_statement and managed_rule_group_statement.
      count = optional(object({}))
      # (Optional) Override the rule action setting to count (i.e., only count matches). Configured as an empty block {}.
      none = optional(object({}))
      # (Optional) Don't override the rule action setting. Configured as an empty block {}.
    }))

    priority = number
    # (Required) If you define more than one Rule in a WebACL, AWS WAF evaluates each request against the rules in order based on the value of priority. AWS WAF processes rules with lower priority first.

    rule_label = optional(set(object({
      #  (Optional) Labels to apply to web requests that match the rule match statement.
      name = optional(string)
      # (Optional) Label string.
    })))

    statement = object({
      # (Required) The AWS WAF processing statement for the rule, for example byte_match_statement or geo_match_statement.

      and_statement = optional(object({
        # (Optional) Logical rule statement used to combine other rule statements with AND logic
        statement = any
        # (Required) Statements to combine with AND logic.
      }))

      asn_match_statement = optional(object({
        asn_list = list(number)
        # (Required) Autonomous System Numbers to match.

        forwarded_ip_config = optional(object({
          fallback_behavior = string
          # (Required) Match behavior when the forwarded IP is invalid.
          header_name = string
          # (Required) HTTP header containing the forwarded IP address.
        }))
      }))

      byte_match_statement = optional(object({
        # (Optional) Rule statement that defines a string match search for AWS WAF to apply to web requests.
        positional_constraint = string
        # (Required) Area within the portion of a web request that you want AWS WAF to search for search_string. Valid values include the following: EXACTLY, STARTS_WITH, ENDS_WITH, CONTAINS, CONTAINS_WORD.
        search_string = string
        # (Required) String value that you want AWS WAF to search for. AWS WAF searches only in the part of web requests that you designate for inspection in field_to_match. The maximum length of the value is 50 bytes.

        field_to_match = optional(object({
          # (Optional) Part of a web request that you want AWS WAF to inspect.
          all_query_arguments = optional(object({}))
          # (Optional) Inspect all query arguments.
          method = optional(object({}))
          # (Optional) Inspect the HTTP method. The method indicates the type of operation that the request is asking the origin to perform.
          query_string = optional(object({}))
          # (Optional) Inspect the query string. This is the part of a URL that appears after a ? character, if any.
          uri_fragment = optional(object({
            fallback_behavior = optional(string)
            # (Optional) Match behavior when AWS WAF cannot parse the URI fragment.
          }))
          uri_path = optional(object({}))
          # (Optional) Inspect the request URI path. This is the part of a web request that identifies a resource.

          body = optional(object({
            # (Optional) Inspect the request body, which immediately follows the request headers.
            oversize_handling = optional(string)
            # (Optional) What WAF should do if the body is larger than WAF can inspect. WAF does not support inspecting the entire contents of the body of a web request when the body exceeds 8 KB (8192 bytes). Only the first 8 KB of the request body are forwarded to WAF by the underlying host service. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          cookies = optional(object({
            # (Optional) Inspect the cookies in the web request.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of cookies to inspect in a web request. You must specify exactly one setting: either all, included_cookies or excluded_cookies.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all cookies.
              included_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that have a key that matches one of the provided values.
              excluded_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the cookies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE
            oversize_handling = string
            # (Required) What AWS WAF should do if the cookies of the request are larger than AWS WAF can inspect. AWS WAF does not support inspecting the entire contents of request cookies when they exceed 8 KB (8192 bytes) or 200 total cookies. The underlying host service forwards a maximum of 200 cookies and at most 8 KB of cookie contents to AWS WAF. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          header_order = optional(object({
            # (Optional) Inspect a string containing the list of the request's header names, ordered as they appear in the web request that AWS WAF receives for inspection.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          headers = optional(object({
            # (Optional) Inspect the request headers.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of headers to inspect in a web request.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all headers.
              included_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that have a key that matches one of the provided values.
              excluded_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the headers to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values include the following: ALL, Key, Value.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          ja3_fingerprint = optional(object({
            # (Optional) Inspect the JA3 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA3 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          ja4_fingerprint = optional(object({
            # (Optional) Inspect the JA4 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA4 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          json_body = optional(object({
            # (Optional) Inspect the request body as JSON.
            match_pattern = object({
              # (Required) The patterns to look for in the JSON body. You must specify exactly one setting: either all or included_paths.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all JSON bodies.
              included_paths = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting JSON bodies that have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the JSON bodies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE.
            oversize_handling = optional(string)
            # (Optional) What to do if the body is larger than can be inspected. Valid values are CONTINUE (default), MATCH and NO_MATCH.
            invalid_fallback_behavior = optional(string)
            # (Optional) What to do when JSON parsing fails. Defaults to evaluating up to the first parsing failure. Valid values are EVALUATE_AS_STRING, MATCH and NO_MATCH.
          }))

          single_header = optional(object({
            # (Optional) Inspect a single header.
            name = string
            # (Required) The name of the request header to inspect.
          }))

          single_query_argument = optional(object({
            # (Optional) Inspect a single query argument.
            name = string
            # (Required) Name of the query header to inspect. This setting must be provided as lower case characters.
          }))
        }))

        pre_parse_text_transformation = optional(set(object({
          priority = number
          # (Required) Relative processing order before parsing the query string.
          type = string
          # (Required) Pre-parse transformation to apply.
        })))
        # (Optional) Transformations applied before parsing individual query arguments. Supported with single_query_argument or all_query_arguments.

        text_transformation = list(object({
          # (Required) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one transformation is required. 
          priority = number
          #  (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
          type = string
          # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
        }))
      }))

      geo_match_statement = optional(object({
        # (Optional) Rule statement used to identify web requests based on country of origin.
        country_codes = list(string)
        # (Required) Array of two-character country codes, for example, [ "US", "CN" ], from the alpha-2 country ISO codes of the ISO 3166 international standard.
        forwarded_ip_config = optional(object({
          # (Optional) Configuration for inspecting IP addresses in an HTTP header that you specify, instead of using the IP address that's reported by the web request origin. 
          fallback_behavior = string
          # (Required) The match status to assign to the web request if the request doesn't have a valid IP address. Valid values include: MATCH or NO_MATCH.
          header_name = string
          # (Required) The name of the HTTP header to use for the IP address.
        }))
      }))

      ip_set_reference_statement = optional(object({
        # (Optional) Rule statement used to detect web requests coming from particular IP addresses or address ranges.
        arn = string
        # (Required) The Amazon Resource Name (ARN) of the IP Set that this statement references.
        ip_set_forwarded_ip_config = optional(object({
          # (Optional) Configuration for inspecting IP addresses in an HTTP header that you specify, instead of using the IP address that's reported by the web request origin.
          fallback_behavior = string
          # (Required) - Match status to assign to the web request if the request doesn't have a valid IP address in the specified position. Valid values include: MATCH or NO_MATCH.
          header_name = string
          # (Required) - Name of the HTTP header to use for the IP address.
          position = string
          # (Required) - Position in the header to search for the IP address. Valid values include: FIRST, LAST, or ANY. If ANY is specified and the header contains more than 10 IP addresses, AWS WAFv2 inspects the last 10.
        }))
      }))

      label_match_statement = optional(object({
        # (Optional) Rule statement that defines a string match search against labels that have been added to the web request by rules that have already run in the web ACL.
        scope = string
        # (Required) Specify whether you want to match using the label name or just the namespace. Valid values are LABEL or NAMESPACE.
        key = string
        # (Required) The label to check for in the web request.
      }))

      managed_rule_group_statement = optional(object({
        # (Optional) Rule statement used to run the rules that are defined in a managed rule group. This statement can not be nested.
        name = string
        # (Required) Name of the managed rule group.
        vendor_name = string
        # (Required) Name of the managed rule group vendor.
        version = optional(string)
        # (Optional) Version of the managed rule group. You can set Version_1.0 or Version_1.1 etc. If you want to use the default version, do not set anything.
        rule_action_override = optional(list(object({
          # (Optional) Action settings to use in the place of the rule actions that are configured inside the rule group. You specify one override for each rule whose action you want to change.
          name = string
          # (Required) Name of the rule to override.

          action_to_use = object({
            # (Required) Override action to use, in place of the configured action of the rule in the rule group.
            allow = optional(object({
              # (Optional) Instructs AWS WAF to allow the web request.
              custom_request_handling = optional(object({
                # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = string
                  # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = string
                  # (Optional) Value of the custom header.
                }))
              }))
            }))

            block = optional(object({
              # (Optional) Instructs AWS WAF to block the web request. See block below for details.
              custom_response = optional(object({
                # (Optional) Defines a custom response for the web request. 
                custom_response_body_key = optional(string)
                # (Optional) References the response body that you want AWS WAF to return to the web request client. This must reference a key defined in a custom_response_body block of this resource.
                response_code = number
                # (Required) The HTTP status code to return to the client.

                response_header = optional(list(object({
                  # (Optional) The insert_header blocks used to define HTTP headers added to the response. 
                  name = optional(string)
                  # (Optional) Name of the custom header. For custom response header insertion, when AWS WAF inserts the header into the response, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the response.
                  value = optional(string)
                  # (Optional) Value of the custom header.
                })))
              }))
            }))

            captcha = optional(object({
              # (Optional) Instructs AWS WAF to run a Captcha check against the web request.
              custom_request_handling = optional(object({
                # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = optional(string)
                  # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = optional(string)
                  # (Optional) Value of the custom header.
                }))
              }))
            }))

            challenge = optional(object({
              # (Optional) Instructs AWS WAF to run a Challenge check against the web request.
              custom_request_handling = optional(object({
                # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = optional(string)
                  # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = optional(string)
                  # (Optional) Value of the custom header.
                }))
              }))
            }))

            count = optional(object({
              # (Optional) Instructs AWS WAF to count the web request and allow it.
              custom_request_handling = optional(object({
                # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = string
                  # (Optional) Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = string
                  # (Optional) Value of the custom header.
                }))
              }))
            }))
          })
        })))

        managed_rule_group_configs = optional(object({
          # (Optional) Additional information that's used by a managed rule group. Only one rule attribute is allowed in each config.
          aws_managed_rules_bot_control_rule_set = optional(object({
            # (Optional) Rule statement used to detect web requests coming from bots.
            enable_machine_learning = optional(bool)
            # (Optional) Whether to use machine learning for bot detection with the targeted inspection level.
            inspection_level = optional(string)
            # (Optional) The inspection level to use for the Bot Control rule group.
          }))

          aws_managed_rules_acfp_rule_set = optional(object({
            # (Optional) Additional configuration for using the Account Creation Fraud Prevention managed rule group. Use this to specify information such as the registration page of your application and the type of content to accept or reject from the client.
            creation_path = string
            # (Required) The path of the account creation endpoint for your application. This is the page on your website that accepts the completed registration form for a new user. This page must accept POST requests.
            registration_page_path = string
            # (Required) The path of the account registration endpoint for your application. This is the page on your website that presents the registration form to new users. This page must accept GET text/html requests.
            enable_regex_in_path = optional(bool)
            # (Optional) Whether or not to allow the use of regular expressions in the login page path.

            request_inspection = optional(object({
              # (Optional) The criteria for inspecting login requests, used by the ATP rule group to validate credentials usage.
              payload_type = string
              # (Required) The payload type for your login endpoint, either JSON or form encoded.

              address_fields = optional(list(object({
                # (Optional) The names of the fields in the request payload that contain your customer's primary physical address.
                identifiers = list(string)
                # (Required) The names of the fields that contain the primary physical address.
              })), [])

              email_field = optional(object({
                # (Optional) The name of the field in the request payload that contains your customer's email.
                identifier = string
                # (Required) The name of the field in the request payload that contains your customer's email.
              }))

              password_field = optional(object({
                # (Optional) Details about your login page password field.
                identifier = string
                # (Required) The name of the password field.
              }))

              phone_number_fields = optional(list(object({
                # (Optional) The names of the fields in the request payload that contain your customer's primary phone number.
                identifiers = list(string)
                # (Required) The names of the fields that contain the primary phone number.
              })), [])

              username_field = optional(object({
                # (Optional) Details about your login page username field.
                identifier = string
                # (Required) The name of the username field.
              }))
            }))

            response_inspection = optional(object({
              # (Optional) The criteria for inspecting responses to login requests, used by the ATP rule group to track login failure rates. Note that Response Inspection is available only on web ACLs that protect CloudFront distributions.
              body_contains = optional(object({
                # (Optional) Configures inspection of the response body.
                success_strings = list(string)
                # (Required) Strings in the body of the response that indicate a successful login attempt.
                failure_strings = list(string)
                # (Required) Strings in the body of the response that indicate a failed login attempt.
              }))

              header = optional(object({
                # (Optional) Configures inspection of the response header
                name = string
                # (Required) The name of the response header to inspect.
                success_values = list(string)
                # (Required) Values in the response header with the specified name that indicate a successful login attempt.
                failure_values = list(string)
                # (Required) Strings in the response header that indicate a failed login attempt.
              }))

              json = optional(object({
                # (Optional) Configures inspection of the response JSON. 
                identifier = string
                # (Required) The identifier for the value to match against in the JSON.
                success_values = list(string)
                # (Required) Strings in the body of the response that indicate a successful login attempt.
                failure_values = list(string)
                # (Required) Strings in the body of the response that indicate a failed login attempt.
              }))

              status_code = optional(object({
                # (Optional) Configures inspection of the response status code.
                success_codes = set(number)
                # (Required) Status codes that indicate a successful login attempt.
                failure_codes = set(number)
                # (Required) Status codes that indicate a failed login attempt.
              }))
            }))
          }))

          aws_managed_rules_anti_ddos_rule_set = optional(object({
            client_side_action_config = object({
              # (Required) Client-side challenge action configuration.
              challenge = object({
                exempt_uri_regular_expression = optional(list(object({
                  regex_string = optional(string)
                  # (Optional) Regular expression matching an exempt request URI.
                })))
                sensitivity = optional(string)
                # (Optional) DDoS suspicion sensitivity used for challenge actions.
                usage_of_action = string
                # (Required) Whether the managed challenge actions are enabled.
              })
            })
            sensitivity_to_block = optional(string)
            # (Optional) DDoS suspicion sensitivity used for blocking.
          }))

          aws_managed_rules_atp_rule_set = optional(object({
            # (Optional) Additional configuration for using the Account Takeover Protection managed rule group. Use this to specify information such as the sign-in page of your application and the type of content to accept or reject from the client.
            login_path = string
            # (Required) The path of the login endpoint for your application.
            enable_regex_in_path = optional(bool)
            # (Optional) Whether or not to allow the use of regular expressions in the login page path.

            request_inspection = optional(object({
              # (Optional) The criteria for inspecting login requests, used by the ATP rule group to validate credentials usage.
              payload_type = string
              # (Required) The payload type for your login endpoint, either JSON or form encoded.

              password_field = optional(object({
                # (Optional) Details about your login page password field.
                identifier = string
                # (Required) The name of the password field.
              }))

              username_field = optional(object({
                # (Optional) Details about your login page username field.
                identifier = string
                # (Required) The name of the username field.
              }))
            }))

            response_inspection = optional(object({
              # (Optional) The criteria for inspecting responses to login requests, used by the ATP rule group to track login failure rates. Note that Response Inspection is available only on web ACLs that protect CloudFront distributions.
              body_contains = optional(object({
                # (Optional) Configures inspection of the response body.
                success_strings = list(string)
                # (Required) Strings in the body of the response that indicate a successful login attempt.
                failure_strings = list(string)
                # (Required) Strings in the body of the response that indicate a failed login attempt.
              }))

              header = optional(object({
                # (Optional) Configures inspection of the response header
                name = string
                # (Required) The name of the response header to inspect.
                success_values = list(string)
                # (Required) Values in the response header with the specified name that indicate a successful login attempt.
                failure_values = list(string)
                # (Required) Strings in the response header that indicate a failed login attempt.
              }))

              json = optional(object({
                # (Optional) Configures inspection of the response JSON. 
                identifier = string
                # (Required) The identifier for the value to match against in the JSON.
                success_values = list(string)
                # (Required) Strings in the body of the response that indicate a successful login attempt.
                failure_values = list(string)
                # (Required) Strings in the body of the response that indicate a failed login attempt.
              }))

              status_code = optional(object({
                # (Optional) Configures inspection of the response status code.
                success_codes = set(number)
                # (Required) Status codes that indicate a successful login attempt.
                failure_codes = set(number)
                # (Required) Status codes that indicate a failed login attempt.
              }))
            }))
          }))

          login_path = optional(string)
          # (Optional, Deprecated) Login endpoint path. Use aws_managed_rules_atp_rule_set.login_path instead.
          payload_type = optional(string)
          # (Optional, Deprecated) Login request payload type. Use aws_managed_rules_atp_rule_set.request_inspection.payload_type instead.

          password_field = optional(object({
            # (Optional, Deprecated) Login password field. Use aws_managed_rules_atp_rule_set.request_inspection.password_field instead.
            identifier = string
            # (Required) The name of the password field.
          }))

          username_field = optional(object({
            # (Optional, Deprecated) Login username field. Use aws_managed_rules_atp_rule_set.request_inspection.username_field instead.
            identifier = string
            # (Required) The name of the username field.
          }))
        }))

        scope_down_statement = optional(any)
        # (Optional) Nested statement that narrows the managed rule group's scope to matching web requests.
      }))

      not_statement = optional(object({
        # (Optional) Logical rule statement used to negate the results of another rule statement. 
        statement = any
        # (Required) Statements to combine with OR logic. You can use any statements that can be nested.
      }))

      or_statement = optional(object({
        # (Optional) Logical rule statement used to combine rules with OR logic. 
        statement = any
        # (Required) Statements to combine with OR logic. You can use any statements that can be nested.
      }))

      rate_based_statement = optional(object({
        # (Optional) Rate-based rule tracks the rate of requests for each originating IP address, and triggers the rule action when the rate exceeds a limit that you specify on the number of requests in any 5-minute time span. This statement can not be nested.
        limit = number
        # (Required) Limit on requests per 5-minute period for a single originating IP address.
        aggregate_key_type = optional(string)
        # (Optional) Setting that indicates how to aggregate the request counts. Valid values include: CONSTANT, CUSTOM_KEYS, FORWARDED_IP, or IP. Default: IP.
        evaluation_window_sec = optional(number)
        # (Optional) The amount of time, in seconds, that AWS WAF should include in its request counts, looking back from the current time. Valid values are 60, 120, 300, and 600. Defaults to 300 (5 minutes).
        forwarded_ip_config = optional(object({
          fallback_behavior = string
          # (Required) Match behavior when the header contains an invalid IP address. Valid values are MATCH or NO_MATCH.
          header_name = string
          # (Required) Name of the HTTP header containing the originating client IP address.
        }))
        # (Optional) Configuration for inspecting IP addresses in an HTTP header. Required when aggregate_key_type is FORWARDED_IP.
        scope_down_statement = optional(any)
        # (Optional) Optional nested statement that narrows the scope of the rate-based statement to matching web requests. This can be any nestable statement, and you can nest statements at any level below this scope-down statement. See statement above for details. If aggregate_key_type is set to CONSTANT, this block is required.

        custom_key = optional(list(object({
          # (Optional) The name of the custom key to use for aggregation.

          asn = optional(object({}))
          # (Optional) Empty block that aggregates requests by Autonomous System Number.
          # (Optional) Use an Autonomous System Number derived from the request IP address as an aggregate key.

          cookie = optional(object({
            # (Optional) Use the value of a cookie in the request as an aggregate key. 
            name = optional(string)
            # (Optional) The name of the cookie to use.
            text_transformation = optional(list(object({
              # (Optional) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. They are used in rate-based rule statements, to transform request components before using them as custom aggregation keys. Atleast one transformation is required.
              priority = number
              # (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
              type = string
              # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
            })))
          }))

          forwarded_ip = optional(object({}))
          # (Optional) Use the first IP address in an HTTP header as an aggregate key.
          http_method = optional(object({}))
          # (Optional) Use the request's HTTP method as an aggregate key.
          ip = optional(object({}))
          # (Optional) Use the request's originating IP address as an aggregate key.

          ja3_fingerprint = optional(object({
            fallback_behavior = string
            # (Required) Match behavior when a JA3 fingerprint cannot be calculated.
          }))

          ja4_fingerprint = optional(object({
            fallback_behavior = string
            # (Required) Match behavior when a JA4 fingerprint cannot be calculated.
          }))

          header = optional(object({
            # (Optional) Use the value of a header in the request as an aggregate key.
            name = optional(string)
            # (Optional) The name of the header to use.
            text_transformation = optional(list(object({
              # (Optional) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. They are used in rate-based rule statements, to transform request components before using them as custom aggregation keys. Atleast one transformation is required.
              priority = number
              # (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
              type = string
              # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
            })))
          }))

          label_namespace = optional(object({
            # (Optional) Use the specified label namespace as an aggregate key.
            namespace = optional(string)
            # (Optional) The namespace to use for aggregation.
          }))

          query_argument = optional(object({
            # (Optional) Use the specified query argument as an aggregate key.
            name = optional(string)
            # (Optional) The name of the query argument to use.
            text_transformation = optional(list(object({
              # (Optional) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. They are used in rate-based rule statements, to transform request components before using them as custom aggregation keys. Atleast one transformation is required.
              priority = number
              # (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
              type = string
              # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
            })))
          }))

          query_string = optional(object({
            # (Optional) Use the specified query string as an aggregate key.
            text_transformation = optional(list(object({
              # (Optional) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. They are used in rate-based rule statements, to transform request components before using them as custom aggregation keys. Atleast one transformation is required. 
              priority = number
              # (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
              type = string
              # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
            })))
          }))

          uri_path = optional(object({
            # (Optional) Use the request's URI path as an aggregate key. 
            text_transformation = optional(list(object({
              # (Optional) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. They are used in rate-based rule statements, to transform request components before using them as custom aggregation keys. Atleast one transformation is required. 
              priority = number
              # (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
              type = string
              # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
            })))
          }))
        })))
      }))

      regex_match_statement = optional(object({
        # (Optional) Rule statement used to search web request components for a match against a single regular expression.
        regex_string = string
        # (Required) String representing the regular expression. Minimum of 1 and maximum of 512 characters.

        field_to_match = optional(object({
          # (Optional) Part of a web request that you want AWS WAF to inspect.
          all_query_arguments = optional(object({}))
          # (Optional) Inspect all query arguments.
          method = optional(object({}))
          # (Optional) Inspect the HTTP method. The method indicates the type of operation that the request is asking the origin to perform.
          query_string = optional(object({}))
          # (Optional) Inspect the query string. This is the part of a URL that appears after a ? character, if any.
          uri_fragment = optional(object({
            fallback_behavior = optional(string)
            # (Optional) Match behavior when AWS WAF cannot parse the URI fragment.
          }))
          uri_path = optional(object({}))
          # (Optional) Inspect the request URI path. This is the part of a web request that identifies a resource.

          body = optional(object({
            # (Optional) Inspect the request body, which immediately follows the request headers.
            oversize_handling = optional(string)
            # (Optional) What WAF should do if the body is larger than WAF can inspect. WAF does not support inspecting the entire contents of the body of a web request when the body exceeds 8 KB (8192 bytes). Only the first 8 KB of the request body are forwarded to WAF by the underlying host service. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          cookies = optional(object({
            # (Optional) Inspect the cookies in the web request.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of cookies to inspect in a web request. You must specify exactly one setting: either all, included_cookies or excluded_cookies.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all cookies.
              included_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that have a key that matches one of the provided values.
              excluded_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the cookies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE
            oversize_handling = string
            # (Required) What AWS WAF should do if the cookies of the request are larger than AWS WAF can inspect. AWS WAF does not support inspecting the entire contents of request cookies when they exceed 8 KB (8192 bytes) or 200 total cookies. The underlying host service forwards a maximum of 200 cookies and at most 8 KB of cookie contents to AWS WAF. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          header_order = optional(object({
            # (Optional) Inspect a string containing the list of the request's header names, ordered as they appear in the web request that AWS WAF receives for inspection.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          headers = optional(object({
            # (Optional) Inspect the request headers.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of headers to inspect in a web request.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all headers.
              included_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that have a key that matches one of the provided values.
              excluded_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the headers to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values include the following: ALL, Key, Value.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          ja3_fingerprint = optional(object({
            # (Optional) Inspect the JA3 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA3 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          ja4_fingerprint = optional(object({
            # (Optional) Inspect the JA4 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA4 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          json_body = optional(object({
            # (Optional) Inspect the request body as JSON.
            match_pattern = object({
              # (Required) The patterns to look for in the JSON body. You must specify exactly one setting: either all or included_paths.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all JSON bodies.
              included_paths = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting JSON bodies that have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the JSON bodies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE.
            oversize_handling = optional(string)
            # (Optional) What to do if the body is larger than can be inspected. Valid values are CONTINUE (default), MATCH and NO_MATCH.
            invalid_fallback_behavior = optional(string)
            # (Optional) What to do when JSON parsing fails. Defaults to evaluating up to the first parsing failure. Valid values are EVALUATE_AS_STRING, MATCH and NO_MATCH.
          }))

          single_header = optional(object({
            # (Optional) Inspect a single header.
            name = string
            # (Required) The name of the request header to inspect.
          }))

          single_query_argument = optional(object({
            # (Optional) Inspect a single query argument.
            name = string
            # (Required) Name of the query header to inspect. This setting must be provided as lower case characters.
          }))
        }))

        pre_parse_text_transformation = optional(set(object({
          priority = number
          # (Required) Relative processing order before parsing the query string.
          type = string
          # (Required) Pre-parse transformation to apply.
        })))
        # (Optional) Transformations applied before parsing individual query arguments. Supported with single_query_argument or all_query_arguments.

        text_transformation = list(object({
          # (Required) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one transformation is required. 
          priority = number
          #  (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
          type = string
          # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
        }))
      }))

      regex_pattern_set_reference_statement = optional(object({
        # (Optional) Rule statement used to search web request components for matches with regular expressions.
        arn = string
        # (Required) The Amazon Resource Name (ARN) of the Regex Pattern Set that this statement references.
        field_to_match = optional(object({
          # (Optional) Part of a web request that you want AWS WAF to inspect.
          all_query_arguments = optional(object({}))
          # (Optional) Inspect all query arguments.
          method = optional(object({}))
          # (Optional) Inspect the HTTP method. The method indicates the type of operation that the request is asking the origin to perform.
          query_string = optional(object({}))
          # (Optional) Inspect the query string. This is the part of a URL that appears after a ? character, if any.
          uri_fragment = optional(object({
            fallback_behavior = optional(string)
            # (Optional) Match behavior when AWS WAF cannot parse the URI fragment.
          }))
          uri_path = optional(object({}))
          # (Optional) Inspect the request URI path. This is the part of a web request that identifies a resource.

          body = optional(object({
            # (Optional) Inspect the request body, which immediately follows the request headers.
            oversize_handling = optional(string)
            # (Optional) What WAF should do if the body is larger than WAF can inspect. WAF does not support inspecting the entire contents of the body of a web request when the body exceeds 8 KB (8192 bytes). Only the first 8 KB of the request body are forwarded to WAF by the underlying host service. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          cookies = optional(object({
            # (Optional) Inspect the cookies in the web request.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of cookies to inspect in a web request. You must specify exactly one setting: either all, included_cookies or excluded_cookies.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all cookies.
              included_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that have a key that matches one of the provided values.
              excluded_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the cookies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE
            oversize_handling = string
            # (Required) What AWS WAF should do if the cookies of the request are larger than AWS WAF can inspect. AWS WAF does not support inspecting the entire contents of request cookies when they exceed 8 KB (8192 bytes) or 200 total cookies. The underlying host service forwards a maximum of 200 cookies and at most 8 KB of cookie contents to AWS WAF. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          header_order = optional(object({
            # (Optional) Inspect a string containing the list of the request's header names, ordered as they appear in the web request that AWS WAF receives for inspection.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          headers = optional(object({
            # (Optional) Inspect the request headers.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of headers to inspect in a web request.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all headers.
              included_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that have a key that matches one of the provided values.
              excluded_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the headers to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values include the following: ALL, Key, Value.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          ja3_fingerprint = optional(object({
            # (Optional) Inspect the JA3 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA3 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          ja4_fingerprint = optional(object({
            # (Optional) Inspect the JA4 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA4 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          json_body = optional(object({
            # (Optional) Inspect the request body as JSON.
            match_pattern = object({
              # (Required) The patterns to look for in the JSON body. You must specify exactly one setting: either all or included_paths.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all JSON bodies.
              included_paths = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting JSON bodies that have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the JSON bodies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE.
            oversize_handling = optional(string)
            # (Optional) What to do if the body is larger than can be inspected. Valid values are CONTINUE (default), MATCH and NO_MATCH.
            invalid_fallback_behavior = optional(string)
            # (Optional) What to do when JSON parsing fails. Defaults to evaluating up to the first parsing failure. Valid values are EVALUATE_AS_STRING, MATCH and NO_MATCH.
          }))

          single_header = optional(object({
            # (Optional) Inspect a single header.
            name = string
            # (Required) The name of the request header to inspect.
          }))

          single_query_argument = optional(object({
            # (Optional) Inspect a single query argument.
            name = string
            # (Required) Name of the query header to inspect. This setting must be provided as lower case characters.
          }))
        }))

        pre_parse_text_transformation = optional(set(object({
          priority = number
          # (Required) Relative processing order before parsing the query string.
          type = string
          # (Required) Pre-parse transformation to apply.
        })))
        # (Optional) Transformations applied before parsing individual query arguments. Supported with single_query_argument or all_query_arguments.

        text_transformation = list(object({
          # (Required) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one transformation is required. 
          priority = number
          #  (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
          type = string
          # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
        }))
      }))

      rule_group_reference_statement = optional(object({
        # (Optional) Rule statement used to run the rules that are defined in an WAFv2 Rule Group.
        arn = string
        # (Required) The Amazon Resource Name (ARN) of the aws_wafv2_rule_group resource.

        rule_action_override = optional(list(object({
          # (Optional) Action settings to use in the place of the rule actions that are configured inside the rule group. You specify one override for each rule whose action you want to change.
          name = string
          # (Required) Name of the rule to override.

          action_to_use = object({
            # (Required) Override action to use, in place of the configured action of the rule in the rule group.
            allow = optional(object({
              # (Optional) Instructs AWS WAF to allow the web request.
              custom_request_handling = optional(object({
                # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = string
                  # Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = string
                  # Value of the custom header.
                }))
              }))
            }))

            block = optional(object({
              # (Optional) Instructs AWS WAF to block the web request. See block below for details.
              custom_response = optional(object({
                # (Optional) Defines a custom response for the web request. 
                custom_response_body_key = optional(string)
                # (Optional) References the response body that you want AWS WAF to return to the web request client. This must reference a key defined in a custom_response_body block of this resource.
                response_code = number
                # (Required) The HTTP status code to return to the client.

                response_header = optional(list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the response. 
                  name = string
                  # Name of the custom header. For custom response header insertion, when AWS WAF inserts the header into the response, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the response.
                  value = string
                  # Value of the custom header.
                })))
              }))
            }))

            captcha = optional(object({
              # (Optional) Instructs AWS WAF to run a Captcha check against the web request.
              custom_request_handling = optional(object({
                # # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = string
                  # Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = string
                  # Value of the custom header.
                }))
              }))
            }))

            challenge = optional(object({
              # (Optional) Instructs AWS WAF to run a Challenge check against the web request.
              custom_request_handling = optional(object({
                # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = string
                  # Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = string
                  # Value of the custom header.
                }))
              }))
            }))

            count = optional(object({
              # (Optional) Instructs AWS WAF to count the web request and allow it.
              custom_request_handling = optional(object({
                # (Optional) Defines custom handling for the web request.
                insert_header = list(object({
                  # (Required) The insert_header blocks used to define HTTP headers added to the request. 
                  name = string
                  # Name of the custom header. For custom request header insertion, when AWS WAF inserts the header into the request, it prefixes this name x-amzn-waf-, to avoid confusion with the headers that are already in the request.
                  value = string
                  # Value of the custom header.
                }))
              }))
            }))
          })
        })))
      }))

      size_constraint_statement = optional(object({
        # (Optional) Rule statement that compares a number of bytes against the size of a request component, using a comparison operator, such as greater than (>) or less than (<).
        comparison_operator = string
        # (Required) Operator to use to compare the request part to the size setting. Valid values include: EQ, NE, LE, LT, GE, or GT.
        size = number
        # (Required) Size, in bytes, to compare to the request part, after any transformations. Valid values are integers between 0 and 21474836480, inclusive.
        field_to_match = optional(object({
          # (Optional) Part of a web request that you want AWS WAF to inspect.
          all_query_arguments = optional(object({}))
          # (Optional) Inspect all query arguments.
          method = optional(object({}))
          # (Optional) Inspect the HTTP method. The method indicates the type of operation that the request is asking the origin to perform.
          query_string = optional(object({}))
          # (Optional) Inspect the query string. This is the part of a URL that appears after a ? character, if any.
          uri_fragment = optional(object({
            fallback_behavior = optional(string)
            # (Optional) Match behavior when AWS WAF cannot parse the URI fragment.
          }))
          uri_path = optional(object({}))
          # (Optional) Inspect the request URI path. This is the part of a web request that identifies a resource.

          body = optional(object({
            # (Optional) Inspect the request body, which immediately follows the request headers.
            oversize_handling = optional(string)
            # (Optional) What WAF should do if the body is larger than WAF can inspect. WAF does not support inspecting the entire contents of the body of a web request when the body exceeds 8 KB (8192 bytes). Only the first 8 KB of the request body are forwarded to WAF by the underlying host service. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          cookies = optional(object({
            # (Optional) Inspect the cookies in the web request.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of cookies to inspect in a web request. You must specify exactly one setting: either all, included_cookies or excluded_cookies.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all cookies.
              included_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that have a key that matches one of the provided values.
              excluded_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the cookies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE
            oversize_handling = string
            # (Required) What AWS WAF should do if the cookies of the request are larger than AWS WAF can inspect. AWS WAF does not support inspecting the entire contents of request cookies when they exceed 8 KB (8192 bytes) or 200 total cookies. The underlying host service forwards a maximum of 200 cookies and at most 8 KB of cookie contents to AWS WAF. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          header_order = optional(object({
            # (Optional) Inspect a string containing the list of the request's header names, ordered as they appear in the web request that AWS WAF receives for inspection.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          headers = optional(object({
            # (Optional) Inspect the request headers.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of headers to inspect in a web request.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all headers.
              included_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that have a key that matches one of the provided values.
              excluded_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the headers to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values include the following: ALL, Key, Value.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          ja3_fingerprint = optional(object({
            # (Optional) Inspect the JA3 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA3 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          ja4_fingerprint = optional(object({
            # (Optional) Inspect the JA4 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA4 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          json_body = optional(object({
            # (Optional) Inspect the request body as JSON.
            match_pattern = object({
              # (Required) The patterns to look for in the JSON body. You must specify exactly one setting: either all or included_paths.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all JSON bodies.
              included_paths = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting JSON bodies that have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the JSON bodies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE.
            oversize_handling = optional(string)
            # (Optional) What to do if the body is larger than can be inspected. Valid values are CONTINUE (default), MATCH and NO_MATCH.
            invalid_fallback_behavior = optional(string)
            # (Optional) What to do when JSON parsing fails. Defaults to evaluating up to the first parsing failure. Valid values are EVALUATE_AS_STRING, MATCH and NO_MATCH.
          }))

          single_header = optional(object({
            # (Optional) Inspect a single header.
            name = string
            # (Required) The name of the request header to inspect.
          }))

          single_query_argument = optional(object({
            # (Optional) Inspect a single query argument.
            name = string
            # (Required) Name of the query header to inspect. This setting must be provided as lower case characters.
          }))
        }))

        pre_parse_text_transformation = optional(set(object({
          priority = number
          # (Required) Relative processing order before parsing the query string.
          type = string
          # (Required) Pre-parse transformation to apply.
        })))
        # (Optional) Transformations applied before parsing individual query arguments. Supported with single_query_argument or all_query_arguments.

        text_transformation = list(object({
          # (Required) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one transformation is required. 
          priority = number
          #  (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
          type = string
          # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
        }))
      }))

      sqli_match_statement = optional(object({
        # (Optional) An SQL injection match condition identifies the part of web requests, such as the URI or the query string, that you want AWS WAF to inspect.
        sensitivity_level = optional(string)
        # (Optional) Sensitivity that you want AWS WAF to use to inspect for SQL injection attacks. Valid values include: LOW, HIGH.
        field_to_match = optional(object({
          # (Optional) Part of a web request that you want AWS WAF to inspect.
          all_query_arguments = optional(object({}))
          # (Optional) Inspect all query arguments.
          method = optional(object({}))
          # (Optional) Inspect the HTTP method. The method indicates the type of operation that the request is asking the origin to perform.
          query_string = optional(object({}))
          # (Optional) Inspect the query string. This is the part of a URL that appears after a ? character, if any.
          uri_fragment = optional(object({
            fallback_behavior = optional(string)
            # (Optional) Match behavior when AWS WAF cannot parse the URI fragment.
          }))
          uri_path = optional(object({}))
          # (Optional) Inspect the request URI path. This is the part of a web request that identifies a resource.

          body = optional(object({
            # (Optional) Inspect the request body, which immediately follows the request headers.
            oversize_handling = optional(string)
            # (Optional) What WAF should do if the body is larger than WAF can inspect. WAF does not support inspecting the entire contents of the body of a web request when the body exceeds 8 KB (8192 bytes). Only the first 8 KB of the request body are forwarded to WAF by the underlying host service. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          cookies = optional(object({
            # (Optional) Inspect the cookies in the web request.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of cookies to inspect in a web request. You must specify exactly one setting: either all, included_cookies or excluded_cookies.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all cookies.
              included_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that have a key that matches one of the provided values.
              excluded_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the cookies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE
            oversize_handling = string
            # (Required) What AWS WAF should do if the cookies of the request are larger than AWS WAF can inspect. AWS WAF does not support inspecting the entire contents of request cookies when they exceed 8 KB (8192 bytes) or 200 total cookies. The underlying host service forwards a maximum of 200 cookies and at most 8 KB of cookie contents to AWS WAF. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          header_order = optional(object({
            # (Optional) Inspect a string containing the list of the request's header names, ordered as they appear in the web request that AWS WAF receives for inspection.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          headers = optional(object({
            # (Optional) Inspect the request headers.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of headers to inspect in a web request.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all headers.
              included_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that have a key that matches one of the provided values.
              excluded_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the headers to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values include the following: ALL, Key, Value.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          ja3_fingerprint = optional(object({
            # (Optional) Inspect the JA3 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA3 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          ja4_fingerprint = optional(object({
            # (Optional) Inspect the JA4 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA4 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          json_body = optional(object({
            # (Optional) Inspect the request body as JSON.
            match_pattern = object({
              # (Required) The patterns to look for in the JSON body. You must specify exactly one setting: either all or included_paths.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all JSON bodies.
              included_paths = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting JSON bodies that have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the JSON bodies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE.
            oversize_handling = optional(string)
            # (Optional) What to do if the body is larger than can be inspected. Valid values are CONTINUE (default), MATCH and NO_MATCH.
            invalid_fallback_behavior = optional(string)
            # (Optional) What to do when JSON parsing fails. Defaults to evaluating up to the first parsing failure. Valid values are EVALUATE_AS_STRING, MATCH and NO_MATCH.
          }))

          single_header = optional(object({
            # (Optional) Inspect a single header.
            name = string
            # (Required) The name of the request header to inspect.
          }))

          single_query_argument = optional(object({
            # (Optional) Inspect a single query argument.
            name = string
            # (Required) Name of the query header to inspect. This setting must be provided as lower case characters.
          }))
        }))

        pre_parse_text_transformation = optional(set(object({
          priority = number
          # (Required) Relative processing order before parsing the query string.
          type = string
          # (Required) Pre-parse transformation to apply.
        })))
        # (Optional) Transformations applied before parsing individual query arguments. Supported with single_query_argument or all_query_arguments.

        text_transformation = list(object({
          # (Required) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one transformation is required. 
          priority = number
          #  (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
          type = string
          # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
        }))
      }))

      xss_match_statement = optional(object({
        # (Optional) Rule statement that defines a cross-site scripting (XSS) match search for AWS WAF to apply to web requests.
        field_to_match = optional(object({
          # (Optional) Part of a web request that you want AWS WAF to inspect.
          all_query_arguments = optional(object({}))
          # (Optional) Inspect all query arguments.
          method = optional(object({}))
          # (Optional) Inspect the HTTP method. The method indicates the type of operation that the request is asking the origin to perform.
          query_string = optional(object({}))
          # (Optional) Inspect the query string. This is the part of a URL that appears after a ? character, if any.
          uri_fragment = optional(object({
            fallback_behavior = optional(string)
            # (Optional) Match behavior when AWS WAF cannot parse the URI fragment.
          }))
          uri_path = optional(object({}))
          # (Optional) Inspect the request URI path. This is the part of a web request that identifies a resource.

          body = optional(object({
            # (Optional) Inspect the request body, which immediately follows the request headers.
            oversize_handling = optional(string)
            # (Optional) What WAF should do if the body is larger than WAF can inspect. WAF does not support inspecting the entire contents of the body of a web request when the body exceeds 8 KB (8192 bytes). Only the first 8 KB of the request body are forwarded to WAF by the underlying host service. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          cookies = optional(object({
            # (Optional) Inspect the cookies in the web request.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of cookies to inspect in a web request. You must specify exactly one setting: either all, included_cookies or excluded_cookies.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all cookies.
              included_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that have a key that matches one of the provided values.
              excluded_cookies = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting cookies that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the cookies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE
            oversize_handling = string
            # (Required) What AWS WAF should do if the cookies of the request are larger than AWS WAF can inspect. AWS WAF does not support inspecting the entire contents of request cookies when they exceed 8 KB (8192 bytes) or 200 total cookies. The underlying host service forwards a maximum of 200 cookies and at most 8 KB of cookie contents to AWS WAF. Valid values: CONTINUE, MATCH, NO_MATCH.
          }))

          header_order = optional(object({
            # (Optional) Inspect a string containing the list of the request's header names, ordered as they appear in the web request that AWS WAF receives for inspection.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          headers = optional(object({
            # (Optional) Inspect the request headers.
            match_pattern = object({
              # (Required) The filter to use to identify the subset of headers to inspect in a web request.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all headers.
              included_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that have a key that matches one of the provided values.
              excluded_headers = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting headers that do not have a key that matches one of the provided values.
            })
            match_scope = string
            # (Required) The parts of the headers to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values include the following: ALL, Key, Value.
            oversize_handling = string
            # (Required) Oversize handling tells AWS WAF what to do with a web request when the request component that the rule inspects is over the limits. Valid values include the following: CONTINUE, MATCH, NO_MATCH.
          }))

          ja3_fingerprint = optional(object({
            # (Optional) Inspect the JA3 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA3 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          ja4_fingerprint = optional(object({
            # (Optional) Inspect the JA4 fingerprint.
            fallback_behavior = string
            # (Required) The match status to assign to the web request if the request does not have a JA4 fingerprint. Valid values include: MATCH or NO_MATCH.
          }))

          json_body = optional(object({
            # (Optional) Inspect the request body as JSON.
            match_pattern = object({
              # (Required) The patterns to look for in the JSON body. You must specify exactly one setting: either all or included_paths.
              all = optional(object({}))
              # (Optional) An empty configuration block that is used for inspecting all JSON bodies.
              included_paths = optional(list(string))
              # (Optional) An array of strings that will be used for inspecting JSON bodies that have a key that matches one of the provided values.
            })
            # (Required) The filter to use to identify the subset of JSON bodies to inspect in a web request.
            match_scope = string
            # (Required) The parts of the JSON bodies to inspect with the rule inspection criteria. If you specify All, AWS WAF inspects both keys and values. Valid values: ALL, KEY, VALUE.
            oversize_handling = optional(string)
            # (Optional) What to do if the body is larger than can be inspected. Valid values are CONTINUE (default), MATCH and NO_MATCH.
            invalid_fallback_behavior = optional(string)
            # (Optional) What to do when JSON parsing fails. Defaults to evaluating up to the first parsing failure. Valid values are EVALUATE_AS_STRING, MATCH and NO_MATCH.
          }))

          single_header = optional(object({
            # (Optional) Inspect a single header.
            name = string
            # (Required) The name of the request header to inspect.
          }))

          single_query_argument = optional(object({
            # (Optional) Inspect a single query argument.
            name = string
            # (Required) Name of the query header to inspect. This setting must be provided as lower case characters.
          }))
        }))

        pre_parse_text_transformation = optional(set(object({
          priority = number
          # (Required) Relative processing order before parsing the query string.
          type = string
          # (Required) Pre-parse transformation to apply.
        })))
        # (Optional) Transformations applied before parsing individual query arguments. Supported with single_query_argument or all_query_arguments.

        text_transformation = list(object({
          # (Required) Text transformations eliminate some of the unusual formatting that attackers use in web requests in an effort to bypass detection. At least one transformation is required. 
          priority = number
          #  (Required) Relative processing order for multiple transformations that are defined for a rule statement. AWS WAF processes all transformations, from lowest priority to highest, before inspecting the transformed content.
          type = string
          # (Required) Transformation to apply, please refer to the Text Transformation documentation for more details.
        }))
      }))
    })

    visibility_config = object({
      # (Required) Defines and enables Amazon CloudWatch metrics and web request sample collection.
      cloudwatch_metrics_enabled = bool
      # (Required) Whether the associated resource sends metrics to CloudWatch.
      metric_name = string
      # (Required) A friendly name of the CloudWatch metric. The name can contain only alphanumeric characters (A-Z, a-z, 0-9) hyphen(-) and underscore (_), with length from one to 128 characters. It can't contain whitespace or metric names reserved for AWS WAF, for example All and Default_Action.
      sampled_requests_enabled = bool
      # (Required) Whether AWS WAF should store a sampling of the web requests that match the rules.
    })
  }))
  default     = []
  description = "(Optional) Rule blocks used to identify the web requests that you want to allow, block, or count."
}

variable "rule_json" {
  type        = string
  default     = null
  description = "(Optional) Raw JSON string to allow more than three nested statements. Conflicts with rule attribute. This is for advanced use cases where more than 3 levels of nested statements are required. There is no drift detection at this time. If you use this attribute instead of rule, you will be foregoing drift detection."
}

variable "scope" {
  type        = string
  description = "(Required, Forces new resource) Specifies whether this is for an AWS CloudFront distribution or for a regional application. Valid values are CLOUDFRONT or REGIONAL. To work with CloudFront, you must also specify the region us-east-1 (N. Virginia) on the AWS provider."
}


variable "token_domains" {
  type        = set(string)
  default     = []
  description = "(Optional) Specifies the domains that AWS WAF should accept in a web request token. This enables the use of tokens across multiple protected websites. When AWS WAF provides a token, it uses the domain of the AWS resource that the web ACL is protecting. If you don't specify a list of token domains, AWS WAF accepts tokens only for the domain of the protected resource. With a token domain list, AWS WAF accepts the resource's host domain plus all domains in the token domain list, including their prefixed subdomains."
}

variable "visibility_config" {
  type = object({
    cloudwatch_metrics_enabled = bool
    # (Required) Whether the associated resource sends metrics to CloudWatch.
    metric_name = string
    # (Required) A friendly name of the CloudWatch metric. The name can contain only alphanumeric characters (A-Z, a-z, 0-9) hyphen(-) and underscore (_), with length from one to 128 characters. It can't contain whitespace or metric names reserved for AWS WAF, for example All and Default_Action.
    sampled_requests_enabled = bool
    # (Required) Whether AWS WAF should store a sampling of the web requests that match the rules. = 
  })
  description = "(Required) Defines and enables Amazon CloudWatch metrics and web request sample collection."
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "(Optional) Map of key-value pairs to associate with the resource. If configured with a provider default_tags configuration block present, tags with matching keys will overwrite those defined at the provider-level."
}
