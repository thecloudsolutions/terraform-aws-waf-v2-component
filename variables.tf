variable "waf_v2_map" {
  type = map(object({
    web_acl = optional(object({
      region        = optional(string)
      scope         = string
      description   = optional(string)
      name          = optional(string)
      name_prefix   = optional(string)
      rule_json     = optional(string)
      token_domains = optional(set(string))

      association_config = optional(object({
        request_body = optional(object({
          api_gateway = optional(object({
            default_size_inspection_limit = string
          }))

          app_runner_service = optional(object({
            default_size_inspection_limit = string
          }))

          cloudfront = optional(object({
            default_size_inspection_limit = string
          }))

          cognito_user_pool = optional(object({
            default_size_inspection_limit = string
          }))

          verified_access_instance = optional(object({
            default_size_inspection_limit = string
          }))
        }))
      }))

      captcha_config = optional(object({
        immunity_time_property = optional(object({
          immunity_time = optional(number)
        }))
      }))

      challenge_config = optional(object({
        immunity_time_property = optional(object({
          immunity_time = optional(number)
        }))
      }))

      custom_response_body = optional(set(object({
        key          = string
        content      = string
        content_type = string
      })))

      data_protection_config = optional(object({
        data_protection = optional(list(object({
          action                     = string
          exclude_rate_based_details = optional(bool)
          exclude_rule_match_details = optional(bool)
          field = object({
            field_keys = optional(list(string))
            field_type = string
          })
        })))
      }))

      default_action = object({
        allow = optional(object({
          custom_request_handling = optional(object({
            insert_header = list(object({
              name  = optional(string)
              value = optional(string)
            }))
          }))
        }))

        block = optional(object({
          custom_response = optional(object({
            response_code            = number
            custom_response_body_key = optional(string)

            response_header = optional(list(object({
              name  = optional(string)
              value = optional(string)
            })))
          }))
        }))
      })

      rule = optional(list(object({
        name     = string
        priority = number

        action = optional(object({
          allow = optional(object({
            custom_request_handling = optional(object({
              insert_header = optional(list(object({
                name  = optional(string)
                value = optional(string)
              })))
            }))
          }))

          block = optional(object({
            custom_response = optional(object({
              response_code            = number
              custom_response_body_key = optional(string)

              response_header = optional(list(object({
                name  = optional(string)
                value = optional(string)
              })))
            }))
          }))

          captcha = optional(object({
            custom_request_handling = optional(object({
              insert_header = optional(list(object({
                name  = optional(string)
                value = optional(string)
              })))
            }))
          }))

          challenge = optional(object({
            custom_request_handling = optional(object({
              insert_header = list(object({
                name  = optional(string)
                value = optional(string)
              }))
            }))
          }))

          count = optional(object({
            custom_request_handling = optional(object({
              insert_header = list(object({
                name  = optional(string)
                value = optional(string)
              }))
            }))
          }))
        }))

        captcha_config = optional(object({
          immunity_time_property = optional(object({
            immunity_time = optional(number)
          }))
        }))

        challenge_config = optional(object({
          immunity_time_property = optional(object({
            immunity_time = optional(number)
          }))
        }))

        override_action = optional(object({
          count = optional(object({}))
          none  = optional(object({}))
        }))

        rule_label = optional(set(object({
          name = optional(string)
        })))

        statement = object({
          and_statement = optional(object({
            statement = any
          }))

          asn_match_statement = optional(object({
            asn_list = list(number)
            forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
            }))
          }))

          byte_match_statement = optional(object({
            positional_constraint = string
            search_string         = string

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          geo_match_statement = optional(object({
            country_codes = optional(list(string))
            forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
            }))
          }))

          ip_set_reference_statement = optional(object({
            arn                = optional(string)
            ip_set_custom_name = optional(string)

            ip_set_forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
              position          = string
            }))
          }))

          label_match_statement = optional(object({
            key   = string
            scope = string
          }))

          managed_rule_group_statement = optional(object({
            name        = string
            vendor_name = string
            version     = optional(string)

            rule_action_override = optional(list(object({
              name = string

              action_to_use = object({
                allow = optional(object({

                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = string
                      value = string
                    }))
                  }))
                }))

                block = optional(object({
                  custom_response = optional(object({
                    response_code            = number
                    custom_response_body_key = optional(string)

                    response_header = optional(list(object({
                      name  = optional(string)
                      value = optional(string)
                    })))
                  }))
                }))

                captcha = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                challenge = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                count = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))
              })
            })))

            managed_rule_group_configs = optional(object({
              aws_managed_rules_bot_control_rule_set = optional(object({
                enable_machine_learning = optional(bool)
                inspection_level        = optional(string)
              }))

              aws_managed_rules_acfp_rule_set = optional(object({
                creation_path          = string
                registration_page_path = string
                enable_regex_in_path   = optional(bool)

                request_inspection = optional(object({
                  payload_type = string

                  address_fields = optional(list(object({
                    identifiers = list(string)
                  })), [])

                  email_field = optional(object({
                    identifier = string
                  }))

                  password_field = optional(object({
                    identifier = string
                  }))

                  phone_number_fields = optional(list(object({
                    identifiers = list(string)
                  })), [])

                  username_field = optional(object({
                    identifier = string
                  }))
                }))

                response_inspection = optional(object({
                  body_contains = optional(object({
                    success_strings = list(string)
                    failure_strings = list(string)
                  }))

                  header = optional(object({
                    name           = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  json = optional(object({
                    identifier     = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  status_code = optional(object({
                    success_codes = set(number)
                    failure_codes = set(number)
                  }))
                }))
              }))

              aws_managed_rules_anti_ddos_rule_set = optional(object({
                client_side_action_config = object({
                  challenge = object({
                    exempt_uri_regular_expression = optional(list(object({
                      regex_string = optional(string)
                    })))
                    sensitivity     = optional(string)
                    usage_of_action = string
                  })
                })
                sensitivity_to_block = optional(string)
              }))

              aws_managed_rules_atp_rule_set = optional(object({
                login_path           = string
                enable_regex_in_path = optional(bool)

                request_inspection = optional(object({
                  payload_type = string

                  password_field = optional(object({
                    identifier = string
                  }))

                  username_field = optional(object({
                    identifier = string
                  }))
                }))

                response_inspection = optional(object({
                  body_contains = optional(object({
                    success_strings = list(string)
                    failure_strings = list(string)
                  }))

                  header = optional(object({
                    name           = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  json = optional(object({
                    identifier     = string
                    success_values = list(string)
                    failure_values = list(string)
                  }))

                  status_code = optional(object({
                    success_codes = set(number)
                    failure_codes = set(number)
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
              }))

              username_field = optional(object({
                # (Optional, Deprecated) Login username field. Use aws_managed_rules_atp_rule_set.request_inspection.username_field instead.
                identifier = string
              }))
            }))

            scope_down_statement = optional(any)
          }))

          not_statement = optional(object({
            statement = any
          }))

          or_statement = optional(object({
            statement = any
          }))

          rate_based_statement = optional(object({
            limit                 = number
            aggregate_key_type    = optional(string)
            evaluation_window_sec = optional(number)
            forwarded_ip_config = optional(object({
              fallback_behavior = string
              header_name       = string
            }))
            scope_down_statement = optional(any)

            custom_key = optional(list(object({
              asn          = optional(object({}))
              forwarded_ip = optional(object({}))
              http_method  = optional(object({}))
              ip           = optional(object({}))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              cookie = optional(object({
                name = optional(string)

                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              header = optional(object({
                name = optional(string)

                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              label_namespace = optional(object({
                namespace = optional(string)
              }))

              query_argument = optional(object({
                name = optional(string)

                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              query_string = optional(object({
                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))

              uri_path = optional(object({
                text_transformation = optional(list(object({
                  priority = number
                  type     = string
                })))
              }))
            })))
          }))

          regex_match_statement = optional(object({
            regex_string = string

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          regex_pattern_set_reference_statement = optional(object({
            arn                           = optional(string)
            regex_pattern_set_custom_name = optional(string)
            # (Optional) Key in regex_pattern_sets. Used when arn is omitted.

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          rule_group_reference_statement = optional(object({
            arn = string

            rule_action_override = optional(list(object({
              name = string

              action_to_use = object({
                allow = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = string
                      value = string
                    }))
                  }))
                }))

                block = optional(object({
                  custom_response = optional(object({
                    response_code            = number
                    custom_response_body_key = optional(string)

                    response_header = optional(list(object({
                      name  = optional(string)
                      value = optional(string)
                    })))
                  }))
                }))

                captcha = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                challenge = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))

                count = optional(object({
                  custom_request_handling = optional(object({
                    insert_header = list(object({
                      name  = optional(string)
                      value = optional(string)
                    }))
                  }))
                }))
              })
            })))
          }))

          size_constraint_statement = optional(object({
            comparison_operator = string
            size                = number

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          sqli_match_statement = optional(object({
            sensitivity_level = optional(string)

            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string
                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))

          xss_match_statement = optional(object({
            field_to_match = optional(object({
              all_query_arguments = optional(object({}))
              method              = optional(object({}))
              query_string        = optional(object({}))
              uri_fragment = optional(object({
                fallback_behavior = optional(string)
              }))
              uri_path = optional(object({}))

              body = optional(object({
                oversize_handling = optional(string)
              }))

              cookies = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_cookies = optional(list(string))
                  excluded_cookies = optional(list(string))
                })
              }))

              header_order = optional(object({
                oversize_handling = string
              }))

              headers = optional(object({
                match_scope       = string
                oversize_handling = string

                match_pattern = object({
                  all              = optional(object({}))
                  included_headers = optional(list(string))
                  excluded_headers = optional(list(string))
                })
              }))

              ja3_fingerprint = optional(object({
                fallback_behavior = string
              }))

              ja4_fingerprint = optional(object({
                fallback_behavior = string
              }))

              json_body = optional(object({
                match_scope               = string
                oversize_handling         = optional(string)
                invalid_fallback_behavior = optional(string)

                match_pattern = object({
                  all            = optional(object({}))
                  included_paths = optional(list(string))
                })
              }))

              single_header = optional(object({
                name = string
              }))

              single_query_argument = optional(object({
                name = string
              }))
            }))

            pre_parse_text_transformation = optional(set(object({
              priority = number
              type     = string
            })))

            text_transformation = list(object({
              priority = number
              type     = string
            }))
          }))
        })

        visibility_config = object({
          cloudwatch_metrics_enabled = bool
          metric_name                = string
          sampled_requests_enabled   = bool
        })
      })), [])

      visibility_config = object({
        cloudwatch_metrics_enabled = bool
        metric_name                = string
        sampled_requests_enabled   = bool
      })

      tags = optional(map(string))
    }))

    web_acl_associations = optional(map(object({
      region       = optional(string)
      resource_arn = string
      web_acl_arn  = optional(string)

      timeouts = optional(object({
        create = optional(string)
      }))
    })), {})

    web_acl_logging_configuration = optional(object({
      region                  = optional(string)
      resource_arn            = optional(string)
      log_destination_configs = set(string)

      logging_filter = optional(object({
        default_behavior = string
        filter = set(object({
          behavior    = string
          requirement = string
          condition = set(object({
            action_condition = optional(object({
              action = string
            }))
            label_name_condition = optional(object({
              label_name = string
            }))
          }))
        }))
      }))

      redacted_fields = optional(list(object({
        method       = optional(object({}))
        query_string = optional(object({}))
        single_header = optional(object({
          name = string
        }))
        uri_path = optional(object({}))
      })))
    }))

    ip_sets = optional(map(object({
      region             = optional(string)
      addresses          = optional(set(string))
      description        = optional(string)
      ip_address_version = string
      name               = optional(string)
      name_prefix        = optional(string)
      scope              = string
      tags               = optional(map(string))
    })), {})

    regex_pattern_sets = optional(map(object({
      region      = optional(string)
      description = optional(string)
      name        = optional(string)
      name_prefix = optional(string)
      regular_expression = optional(set(object({
        regex_string = string
      })))
      scope = string
      tags  = optional(map(string))
    })), {})
  }))

  description = "Keyed collection of waf_v2 definitions"
}
