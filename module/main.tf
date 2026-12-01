module "web_acl" {
  source = "../resources/web_acl"

  count = var.web_acl != null ? 1 : 0

  region = lookup(var.web_acl, "region", null)

  association_config     = lookup(var.web_acl, "association_config", null)
  captcha_config         = lookup(var.web_acl, "captcha_config", null)
  challenge_config       = lookup(var.web_acl, "challenge_config", null)
  custom_response_body   = lookup(var.web_acl, "custom_response_body", null)
  data_protection_config = lookup(var.web_acl, "data_protection_config", null)
  default_action         = var.web_acl.default_action
  description            = lookup(var.web_acl, "description", null)
  name                   = lookup(var.web_acl, "name", null)
  name_prefix            = lookup(var.web_acl, "name_prefix", null)
  rule_json              = lookup(var.web_acl, "rule_json", null)
  rule = [
    for rule in var.web_acl.rule : merge(
      rule,
      {
        statement = merge(
          rule.statement,

          try(rule.statement.regex_pattern_set_reference_statement, null) != null ? {
            regex_pattern_set_reference_statement = {
              arn = (
                try(rule.statement.regex_pattern_set_reference_statement.arn, null) != null
                ? rule.statement.regex_pattern_set_reference_statement.arn
                : try(rule.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                ? module.regex_pattern_set[
                  rule.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                ].arn
                : null
              )

              field_to_match                = try(rule.statement.regex_pattern_set_reference_statement.field_to_match, null)
              pre_parse_text_transformation = try(rule.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
              text_transformation           = rule.statement.regex_pattern_set_reference_statement.text_transformation
            }
          } : {},

          try(rule.statement.ip_set_reference_statement, null) != null ? {
            ip_set_reference_statement = {
              arn = (
                try(rule.statement.ip_set_reference_statement.arn, null) != null
                ? rule.statement.ip_set_reference_statement.arn
                : try(rule.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                ? module.ip_set[
                  rule.statement.ip_set_reference_statement.ip_set_custom_name
                ].arn
                : null
              )

              ip_set_forwarded_ip_config = try(
                rule.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                null
              )
            }
          } : {},

          try(rule.statement.and_statement, null) != null ? {
            and_statement = merge(
              rule.statement.and_statement,
              {
                statement = [
                  for statement in rule.statement.and_statement.statement : merge(
                    statement,

                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                      regex_pattern_set_reference_statement = {
                        arn = (
                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                          ? statement.regex_pattern_set_reference_statement.arn
                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                          ? module.regex_pattern_set[
                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                          ].arn
                          : null
                        )

                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                      }
                    } : {},

                    try(statement.ip_set_reference_statement, null) != null ? {
                      ip_set_reference_statement = {
                        arn = (
                          try(statement.ip_set_reference_statement.arn, null) != null
                          ? statement.ip_set_reference_statement.arn
                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                          ? module.ip_set[
                            statement.ip_set_reference_statement.ip_set_custom_name
                          ].arn
                          : null
                        )

                        ip_set_forwarded_ip_config = try(
                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                          null
                        )
                      }
                    } : {},

                    try(statement.and_statement, null) != null ? {
                      and_statement = merge(
                        statement.and_statement,
                        {
                          statement = [
                            for statement in statement.and_statement.statement : merge(
                              statement,

                              try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                regex_pattern_set_reference_statement = {
                                  arn = (
                                    try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                    ? statement.regex_pattern_set_reference_statement.arn
                                    : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                    ? module.regex_pattern_set[
                                      statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                  pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                  text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                }
                              } : {},

                              try(statement.ip_set_reference_statement, null) != null ? {
                                ip_set_reference_statement = {
                                  arn = (
                                    try(statement.ip_set_reference_statement.arn, null) != null
                                    ? statement.ip_set_reference_statement.arn
                                    : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                    ? module.ip_set[
                                      statement.ip_set_reference_statement.ip_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  ip_set_forwarded_ip_config = try(
                                    statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                    null
                                  )
                                }
                              } : {},

                              try(statement.and_statement, null) != null ? {
                                and_statement = merge(
                                  statement.and_statement,
                                  {
                                    statement = [
                                      for statement in statement.and_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.or_statement, null) != null ? {
                                or_statement = merge(
                                  statement.or_statement,
                                  {
                                    statement = [
                                      for statement in statement.or_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.not_statement, null) != null ? {
                                not_statement = {
                                  statement = merge(
                                    statement.not_statement.statement,

                                    try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.ip_set_reference_statement.arn
                                          : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                }
                              } : {}
                            )
                          ]
                        }
                      )
                    } : {},

                    try(statement.or_statement, null) != null ? {
                      or_statement = merge(
                        statement.or_statement,
                        {
                          statement = [
                            for statement in statement.or_statement.statement : merge(
                              statement,

                              try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                regex_pattern_set_reference_statement = {
                                  arn = (
                                    try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                    ? statement.regex_pattern_set_reference_statement.arn
                                    : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                    ? module.regex_pattern_set[
                                      statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                  pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                  text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                }
                              } : {},

                              try(statement.ip_set_reference_statement, null) != null ? {
                                ip_set_reference_statement = {
                                  arn = (
                                    try(statement.ip_set_reference_statement.arn, null) != null
                                    ? statement.ip_set_reference_statement.arn
                                    : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                    ? module.ip_set[
                                      statement.ip_set_reference_statement.ip_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  ip_set_forwarded_ip_config = try(
                                    statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                    null
                                  )
                                }
                              } : {},

                              try(statement.and_statement, null) != null ? {
                                and_statement = merge(
                                  statement.and_statement,
                                  {
                                    statement = [
                                      for statement in statement.and_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.or_statement, null) != null ? {
                                or_statement = merge(
                                  statement.or_statement,
                                  {
                                    statement = [
                                      for statement in statement.or_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.not_statement, null) != null ? {
                                not_statement = {
                                  statement = merge(
                                    statement.not_statement.statement,

                                    try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.ip_set_reference_statement.arn
                                          : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                }
                              } : {}
                            )
                          ]
                        }
                      )
                    } : {},

                    try(statement.not_statement, null) != null ? {
                      not_statement = {
                        statement = merge(
                          try(statement.not_statement.statement, statement.not_statement),

                          try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement, null) != null ? {
                            regex_pattern_set_reference_statement = {
                              arn = (
                                try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn, null) != null
                                ? try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn
                                : try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                ? module.regex_pattern_set[
                                  try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                ].arn
                                : null
                              )

                              field_to_match                = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.field_to_match, null)
                              pre_parse_text_transformation = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                              text_transformation           = try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.text_transformation
                            }
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement, null) != null ? {
                            ip_set_reference_statement = {
                              arn = (
                                try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn, null) != null
                                ? try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn
                                : try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name, null) != null
                                ? module.ip_set[
                                  try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name
                                ].arn
                                : null
                              )

                              ip_set_forwarded_ip_config = try(
                                try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_forwarded_ip_config,
                                null
                              )
                            }
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).and_statement, null) != null ? {
                            and_statement = merge(
                              try(statement.not_statement.statement, statement.not_statement).and_statement,
                              {
                                statement = [
                                  for statement in try(statement.not_statement.statement, statement.not_statement).and_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).or_statement, null) != null ? {
                            or_statement = merge(
                              try(statement.not_statement.statement, statement.not_statement).or_statement,
                              {
                                statement = [
                                  for statement in try(statement.not_statement.statement, statement.not_statement).or_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).not_statement, null) != null ? {
                            not_statement = {
                              statement = merge(
                                try(statement.not_statement.statement, statement.not_statement).not_statement.statement,

                                try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                  regex_pattern_set_reference_statement = {
                                    arn = (
                                      try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                      ? try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.arn
                                      : try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                      ? module.regex_pattern_set[
                                        try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    field_to_match                = try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                    pre_parse_text_transformation = try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                    text_transformation           = try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                  }
                                } : {},

                                try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement, null) != null ? {
                                  ip_set_reference_statement = {
                                    arn = (
                                      try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.arn, null) != null
                                      ? try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.arn
                                      : try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                      ? module.ip_set[
                                        try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    ip_set_forwarded_ip_config = try(
                                      try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                      null
                                    )
                                  }
                                } : {}
                              )
                            }
                          } : {}
                        )
                      }
                    } : {}
                  )
                ]
              }
            )
          } : {},

          try(rule.statement.or_statement, null) != null ? {
            or_statement = merge(
              rule.statement.or_statement,
              {
                statement = [
                  for statement in rule.statement.or_statement.statement : merge(
                    statement,

                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                      regex_pattern_set_reference_statement = {
                        arn = (
                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                          ? statement.regex_pattern_set_reference_statement.arn
                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                          ? module.regex_pattern_set[
                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                          ].arn
                          : null
                        )

                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                      }
                    } : {},

                    try(statement.ip_set_reference_statement, null) != null ? {
                      ip_set_reference_statement = {
                        arn = (
                          try(statement.ip_set_reference_statement.arn, null) != null
                          ? statement.ip_set_reference_statement.arn
                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                          ? module.ip_set[
                            statement.ip_set_reference_statement.ip_set_custom_name
                          ].arn
                          : null
                        )

                        ip_set_forwarded_ip_config = try(
                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                          null
                        )
                      }
                    } : {},

                    try(statement.and_statement, null) != null ? {
                      and_statement = merge(
                        statement.and_statement,
                        {
                          statement = [
                            for statement in statement.and_statement.statement : merge(
                              statement,

                              try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                regex_pattern_set_reference_statement = {
                                  arn = (
                                    try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                    ? statement.regex_pattern_set_reference_statement.arn
                                    : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                    ? module.regex_pattern_set[
                                      statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                  pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                  text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                }
                              } : {},

                              try(statement.ip_set_reference_statement, null) != null ? {
                                ip_set_reference_statement = {
                                  arn = (
                                    try(statement.ip_set_reference_statement.arn, null) != null
                                    ? statement.ip_set_reference_statement.arn
                                    : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                    ? module.ip_set[
                                      statement.ip_set_reference_statement.ip_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  ip_set_forwarded_ip_config = try(
                                    statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                    null
                                  )
                                }
                              } : {},

                              try(statement.and_statement, null) != null ? {
                                and_statement = merge(
                                  statement.and_statement,
                                  {
                                    statement = [
                                      for statement in statement.and_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.or_statement, null) != null ? {
                                or_statement = merge(
                                  statement.or_statement,
                                  {
                                    statement = [
                                      for statement in statement.or_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.not_statement, null) != null ? {
                                not_statement = {
                                  statement = merge(
                                    statement.not_statement.statement,

                                    try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.ip_set_reference_statement.arn
                                          : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                }
                              } : {}
                            )
                          ]
                        }
                      )
                    } : {},

                    try(statement.or_statement, null) != null ? {
                      or_statement = merge(
                        statement.or_statement,
                        {
                          statement = [
                            for statement in statement.or_statement.statement : merge(
                              statement,

                              try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                regex_pattern_set_reference_statement = {
                                  arn = (
                                    try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                    ? statement.regex_pattern_set_reference_statement.arn
                                    : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                    ? module.regex_pattern_set[
                                      statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                  pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                  text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                }
                              } : {},

                              try(statement.ip_set_reference_statement, null) != null ? {
                                ip_set_reference_statement = {
                                  arn = (
                                    try(statement.ip_set_reference_statement.arn, null) != null
                                    ? statement.ip_set_reference_statement.arn
                                    : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                    ? module.ip_set[
                                      statement.ip_set_reference_statement.ip_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  ip_set_forwarded_ip_config = try(
                                    statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                    null
                                  )
                                }
                              } : {},

                              try(statement.and_statement, null) != null ? {
                                and_statement = merge(
                                  statement.and_statement,
                                  {
                                    statement = [
                                      for statement in statement.and_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.or_statement, null) != null ? {
                                or_statement = merge(
                                  statement.or_statement,
                                  {
                                    statement = [
                                      for statement in statement.or_statement.statement : merge(
                                        statement,

                                        try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                          regex_pattern_set_reference_statement = {
                                            arn = (
                                              try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                              ? statement.regex_pattern_set_reference_statement.arn
                                              : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                              ? module.regex_pattern_set[
                                                statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                            pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                            text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                          }
                                        } : {},

                                        try(statement.ip_set_reference_statement, null) != null ? {
                                          ip_set_reference_statement = {
                                            arn = (
                                              try(statement.ip_set_reference_statement.arn, null) != null
                                              ? statement.ip_set_reference_statement.arn
                                              : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                              ? module.ip_set[
                                                statement.ip_set_reference_statement.ip_set_custom_name
                                              ].arn
                                              : null
                                            )

                                            ip_set_forwarded_ip_config = try(
                                              statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                              null
                                            )
                                          }
                                        } : {}
                                      )
                                    ]
                                  }
                                )
                              } : {},

                              try(statement.not_statement, null) != null ? {
                                not_statement = {
                                  statement = merge(
                                    statement.not_statement.statement,

                                    try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.not_statement.statement.ip_set_reference_statement.arn
                                          : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                }
                              } : {}
                            )
                          ]
                        }
                      )
                    } : {},

                    try(statement.not_statement, null) != null ? {
                      not_statement = {
                        statement = merge(
                          try(statement.not_statement.statement, statement.not_statement),

                          try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement, null) != null ? {
                            regex_pattern_set_reference_statement = {
                              arn = (
                                try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn, null) != null
                                ? try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn
                                : try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                ? module.regex_pattern_set[
                                  try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                ].arn
                                : null
                              )

                              field_to_match                = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.field_to_match, null)
                              pre_parse_text_transformation = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                              text_transformation           = try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.text_transformation
                            }
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement, null) != null ? {
                            ip_set_reference_statement = {
                              arn = (
                                try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn, null) != null
                                ? try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn
                                : try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name, null) != null
                                ? module.ip_set[
                                  try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name
                                ].arn
                                : null
                              )

                              ip_set_forwarded_ip_config = try(
                                try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_forwarded_ip_config,
                                null
                              )
                            }
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).and_statement, null) != null ? {
                            and_statement = merge(
                              try(statement.not_statement.statement, statement.not_statement).and_statement,
                              {
                                statement = [
                                  for statement in try(statement.not_statement.statement, statement.not_statement).and_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).or_statement, null) != null ? {
                            or_statement = merge(
                              try(statement.not_statement.statement, statement.not_statement).or_statement,
                              {
                                statement = [
                                  for statement in try(statement.not_statement.statement, statement.not_statement).or_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(try(statement.not_statement.statement, statement.not_statement).not_statement, null) != null ? {
                            not_statement = {
                              statement = merge(
                                try(statement.not_statement.statement, statement.not_statement).not_statement.statement,

                                try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                  regex_pattern_set_reference_statement = {
                                    arn = (
                                      try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                      ? try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.arn
                                      : try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                      ? module.regex_pattern_set[
                                        try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    field_to_match                = try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                    pre_parse_text_transformation = try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                    text_transformation           = try(statement.not_statement.statement, statement.not_statement).not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                  }
                                } : {},

                                try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement, null) != null ? {
                                  ip_set_reference_statement = {
                                    arn = (
                                      try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.arn, null) != null
                                      ? try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.arn
                                      : try(try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                      ? module.ip_set[
                                        try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    ip_set_forwarded_ip_config = try(
                                      try(statement.not_statement.statement, statement.not_statement).not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                      null
                                    )
                                  }
                                } : {}
                              )
                            }
                          } : {}
                        )
                      }
                    } : {}
                  )
                ]
              }
            )
          } : {},

          try(rule.statement.not_statement, null) != null ? {
            not_statement = {
              statement = merge(
                rule.statement.not_statement.statement,

                try(rule.statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                  regex_pattern_set_reference_statement = {
                    arn = (
                      try(rule.statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                      ? rule.statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                      : try(rule.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                      ? module.regex_pattern_set[
                        rule.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                      ].arn
                      : null
                    )

                    field_to_match                = try(rule.statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                    pre_parse_text_transformation = try(rule.statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                    text_transformation           = rule.statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                  }
                } : {},

                try(rule.statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                  ip_set_reference_statement = {
                    arn = (
                      try(rule.statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                      ? rule.statement.not_statement.statement.ip_set_reference_statement.arn
                      : try(rule.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                      ? module.ip_set[
                        rule.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                      ].arn
                      : null
                    )

                    ip_set_forwarded_ip_config = try(
                      rule.statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                      null
                    )
                  }
                } : {},

                try(rule.statement.not_statement.statement.and_statement, null) != null ? {
                  and_statement = merge(
                    rule.statement.not_statement.statement.and_statement,
                    {
                      statement = [
                        for statement in rule.statement.not_statement.statement.and_statement.statement : merge(
                          statement,

                          try(statement.regex_pattern_set_reference_statement, null) != null ? {
                            regex_pattern_set_reference_statement = {
                              arn = (
                                try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                ? statement.regex_pattern_set_reference_statement.arn
                                : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                ? module.regex_pattern_set[
                                  statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                ].arn
                                : null
                              )

                              field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                              pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                              text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                            }
                          } : {},

                          try(statement.ip_set_reference_statement, null) != null ? {
                            ip_set_reference_statement = {
                              arn = (
                                try(statement.ip_set_reference_statement.arn, null) != null
                                ? statement.ip_set_reference_statement.arn
                                : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                ? module.ip_set[
                                  statement.ip_set_reference_statement.ip_set_custom_name
                                ].arn
                                : null
                              )

                              ip_set_forwarded_ip_config = try(
                                statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                null
                              )
                            }
                          } : {},

                          try(statement.and_statement, null) != null ? {
                            and_statement = merge(
                              statement.and_statement,
                              {
                                statement = [
                                  for statement in statement.and_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(statement.or_statement, null) != null ? {
                            or_statement = merge(
                              statement.or_statement,
                              {
                                statement = [
                                  for statement in statement.or_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(statement.not_statement, null) != null ? {
                            not_statement = {
                              statement = merge(
                                statement.not_statement.statement,

                                try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                  regex_pattern_set_reference_statement = {
                                    arn = (
                                      try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                      ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                      : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                      ? module.regex_pattern_set[
                                        statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                    pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                    text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                  }
                                } : {},

                                try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                  ip_set_reference_statement = {
                                    arn = (
                                      try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                      ? statement.not_statement.statement.ip_set_reference_statement.arn
                                      : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                      ? module.ip_set[
                                        statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    ip_set_forwarded_ip_config = try(
                                      statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                      null
                                    )
                                  }
                                } : {}
                              )
                            }
                          } : {}
                        )
                      ]
                    }
                  )
                } : {},

                try(rule.statement.not_statement.statement.or_statement, null) != null ? {
                  or_statement = merge(
                    rule.statement.not_statement.statement.or_statement,
                    {
                      statement = [
                        for statement in rule.statement.not_statement.statement.or_statement.statement : merge(
                          statement,

                          try(statement.regex_pattern_set_reference_statement, null) != null ? {
                            regex_pattern_set_reference_statement = {
                              arn = (
                                try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                ? statement.regex_pattern_set_reference_statement.arn
                                : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                ? module.regex_pattern_set[
                                  statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                ].arn
                                : null
                              )

                              field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                              pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                              text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                            }
                          } : {},

                          try(statement.ip_set_reference_statement, null) != null ? {
                            ip_set_reference_statement = {
                              arn = (
                                try(statement.ip_set_reference_statement.arn, null) != null
                                ? statement.ip_set_reference_statement.arn
                                : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                ? module.ip_set[
                                  statement.ip_set_reference_statement.ip_set_custom_name
                                ].arn
                                : null
                              )

                              ip_set_forwarded_ip_config = try(
                                statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                null
                              )
                            }
                          } : {},

                          try(statement.and_statement, null) != null ? {
                            and_statement = merge(
                              statement.and_statement,
                              {
                                statement = [
                                  for statement in statement.and_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(statement.or_statement, null) != null ? {
                            or_statement = merge(
                              statement.or_statement,
                              {
                                statement = [
                                  for statement in statement.or_statement.statement : merge(
                                    statement,

                                    try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                      regex_pattern_set_reference_statement = {
                                        arn = (
                                          try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                          ? statement.regex_pattern_set_reference_statement.arn
                                          : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                          ? module.regex_pattern_set[
                                            statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                        pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                        text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                      }
                                    } : {},

                                    try(statement.ip_set_reference_statement, null) != null ? {
                                      ip_set_reference_statement = {
                                        arn = (
                                          try(statement.ip_set_reference_statement.arn, null) != null
                                          ? statement.ip_set_reference_statement.arn
                                          : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                          ? module.ip_set[
                                            statement.ip_set_reference_statement.ip_set_custom_name
                                          ].arn
                                          : null
                                        )

                                        ip_set_forwarded_ip_config = try(
                                          statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                          null
                                        )
                                      }
                                    } : {}
                                  )
                                ]
                              }
                            )
                          } : {},

                          try(statement.not_statement, null) != null ? {
                            not_statement = {
                              statement = merge(
                                statement.not_statement.statement,

                                try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                  regex_pattern_set_reference_statement = {
                                    arn = (
                                      try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                      ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                      : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                      ? module.regex_pattern_set[
                                        statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                    pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                    text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                  }
                                } : {},

                                try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                  ip_set_reference_statement = {
                                    arn = (
                                      try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                      ? statement.not_statement.statement.ip_set_reference_statement.arn
                                      : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                      ? module.ip_set[
                                        statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    ip_set_forwarded_ip_config = try(
                                      statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                      null
                                    )
                                  }
                                } : {}
                              )
                            }
                          } : {}
                        )
                      ]
                    }
                  )
                } : {},

                try(rule.statement.not_statement.statement.not_statement, null) != null ? {
                  not_statement = {
                    statement = merge(
                      rule.statement.not_statement.statement.not_statement.statement,

                      try(rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                        regex_pattern_set_reference_statement = {
                          arn = (
                            try(rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                            ? rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                            : try(rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                            ? module.regex_pattern_set[
                              rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                            ].arn
                            : null
                          )

                          field_to_match                = try(rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                          pre_parse_text_transformation = try(rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                          text_transformation           = rule.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                        }
                      } : {},

                      try(rule.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                        ip_set_reference_statement = {
                          arn = (
                            try(rule.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                            ? rule.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.arn
                            : try(rule.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                            ? module.ip_set[
                              rule.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                            ].arn
                            : null
                          )

                          ip_set_forwarded_ip_config = try(
                            rule.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                            null
                          )
                        }
                      } : {},

                      try(rule.statement.not_statement.statement.not_statement.statement.and_statement, null) != null ? {
                        and_statement = merge(
                          rule.statement.not_statement.statement.not_statement.statement.and_statement,
                          {
                            statement = [
                              for statement in rule.statement.not_statement.statement.not_statement.statement.and_statement.statement : merge(
                                statement,

                                try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                  regex_pattern_set_reference_statement = {
                                    arn = (
                                      try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                      ? statement.regex_pattern_set_reference_statement.arn
                                      : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                      ? module.regex_pattern_set[
                                        statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                    pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                    text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                  }
                                } : {},

                                try(statement.ip_set_reference_statement, null) != null ? {
                                  ip_set_reference_statement = {
                                    arn = (
                                      try(statement.ip_set_reference_statement.arn, null) != null
                                      ? statement.ip_set_reference_statement.arn
                                      : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                      ? module.ip_set[
                                        statement.ip_set_reference_statement.ip_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    ip_set_forwarded_ip_config = try(
                                      statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                      null
                                    )
                                  }
                                } : {}
                              )
                            ]
                          }
                        )
                      } : {},

                      try(rule.statement.not_statement.statement.not_statement.statement.or_statement, null) != null ? {
                        or_statement = merge(
                          rule.statement.not_statement.statement.not_statement.statement.or_statement,
                          {
                            statement = [
                              for statement in rule.statement.not_statement.statement.not_statement.statement.or_statement.statement : merge(
                                statement,

                                try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                  regex_pattern_set_reference_statement = {
                                    arn = (
                                      try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                      ? statement.regex_pattern_set_reference_statement.arn
                                      : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                      ? module.regex_pattern_set[
                                        statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                    pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                    text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                  }
                                } : {},

                                try(statement.ip_set_reference_statement, null) != null ? {
                                  ip_set_reference_statement = {
                                    arn = (
                                      try(statement.ip_set_reference_statement.arn, null) != null
                                      ? statement.ip_set_reference_statement.arn
                                      : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                      ? module.ip_set[
                                        statement.ip_set_reference_statement.ip_set_custom_name
                                      ].arn
                                      : null
                                    )

                                    ip_set_forwarded_ip_config = try(
                                      statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                      null
                                    )
                                  }
                                } : {}
                              )
                            ]
                          }
                        )
                      } : {},

                      try(rule.statement.not_statement.statement.not_statement.statement.not_statement, null) != null ? {
                        not_statement = {
                          statement = merge(
                            rule.statement.not_statement.statement.not_statement.statement.not_statement.statement,

                            try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                              regex_pattern_set_reference_statement = {
                                arn = (
                                  try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                  ? rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                  : try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                  ? module.regex_pattern_set[
                                    rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                  ].arn
                                  : null
                                )

                                field_to_match                = try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                pre_parse_text_transformation = try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                text_transformation           = rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                              }
                            } : {},

                            try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                              ip_set_reference_statement = {
                                arn = (
                                  try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                  ? rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.arn
                                  : try(rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                  ? module.ip_set[
                                    rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                  ].arn
                                  : null
                                )

                                ip_set_forwarded_ip_config = try(
                                  rule.statement.not_statement.statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                  null
                                )
                              }
                            } : {}
                          )
                        }
                      } : {}
                    )
                  }
                } : {}
              )
            }
          } : {},

          try(rule.statement.managed_rule_group_statement, null) != null ? {
            managed_rule_group_statement = merge(
              rule.statement.managed_rule_group_statement,
              try(rule.statement.managed_rule_group_statement.scope_down_statement, null) != null ? {
                scope_down_statement = merge(
                  rule.statement.managed_rule_group_statement.scope_down_statement,

                  try(rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement, null) != null ? {
                    regex_pattern_set_reference_statement = {
                      arn = (
                        try(rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement.arn, null) != null
                        ? rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement.arn
                        : try(rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                        ? module.regex_pattern_set[
                          rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                        ].arn
                        : null
                      )

                      field_to_match                = try(rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement.field_to_match, null)
                      pre_parse_text_transformation = try(rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                      text_transformation           = rule.statement.managed_rule_group_statement.scope_down_statement.regex_pattern_set_reference_statement.text_transformation
                    }
                  } : {},

                  try(rule.statement.managed_rule_group_statement.scope_down_statement.ip_set_reference_statement, null) != null ? {
                    ip_set_reference_statement = {
                      arn = (
                        try(rule.statement.managed_rule_group_statement.scope_down_statement.ip_set_reference_statement.arn, null) != null
                        ? rule.statement.managed_rule_group_statement.scope_down_statement.ip_set_reference_statement.arn
                        : try(rule.statement.managed_rule_group_statement.scope_down_statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                        ? module.ip_set[
                          rule.statement.managed_rule_group_statement.scope_down_statement.ip_set_reference_statement.ip_set_custom_name
                        ].arn
                        : null
                      )

                      ip_set_forwarded_ip_config = try(
                        rule.statement.managed_rule_group_statement.scope_down_statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                        null
                      )
                    }
                  } : {},

                  try(rule.statement.managed_rule_group_statement.scope_down_statement.and_statement, null) != null ? {
                    and_statement = merge(
                      rule.statement.managed_rule_group_statement.scope_down_statement.and_statement,
                      {
                        statement = [
                          for statement in rule.statement.managed_rule_group_statement.scope_down_statement.and_statement.statement : merge(
                            statement,

                            try(statement.regex_pattern_set_reference_statement, null) != null ? {
                              regex_pattern_set_reference_statement = {
                                arn = (
                                  try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                  ? statement.regex_pattern_set_reference_statement.arn
                                  : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                  ? module.regex_pattern_set[
                                    statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                  ].arn
                                  : null
                                )

                                field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                              }
                            } : {},

                            try(statement.ip_set_reference_statement, null) != null ? {
                              ip_set_reference_statement = {
                                arn = (
                                  try(statement.ip_set_reference_statement.arn, null) != null
                                  ? statement.ip_set_reference_statement.arn
                                  : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                  ? module.ip_set[
                                    statement.ip_set_reference_statement.ip_set_custom_name
                                  ].arn
                                  : null
                                )

                                ip_set_forwarded_ip_config = try(
                                  statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                  null
                                )
                              }
                            } : {},

                            try(statement.and_statement, null) != null ? {
                              and_statement = merge(
                                statement.and_statement,
                                {
                                  statement = [
                                    for statement in statement.and_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.or_statement, null) != null ? {
                              or_statement = merge(
                                statement.or_statement,
                                {
                                  statement = [
                                    for statement in statement.or_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.not_statement, null) != null ? {
                              not_statement = {
                                statement = merge(
                                  try(statement.not_statement.statement, statement.not_statement),

                                  try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn, null) != null
                                        ? try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn
                                        : try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn, null) != null
                                        ? try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn
                                        : try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              }
                            } : {}
                          )
                        ]
                      }
                    )
                  } : {},

                  try(rule.statement.managed_rule_group_statement.scope_down_statement.or_statement, null) != null ? {
                    or_statement = merge(
                      rule.statement.managed_rule_group_statement.scope_down_statement.or_statement,
                      {
                        statement = [
                          for statement in rule.statement.managed_rule_group_statement.scope_down_statement.or_statement.statement : merge(
                            statement,

                            try(statement.regex_pattern_set_reference_statement, null) != null ? {
                              regex_pattern_set_reference_statement = {
                                arn = (
                                  try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                  ? statement.regex_pattern_set_reference_statement.arn
                                  : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                  ? module.regex_pattern_set[
                                    statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                  ].arn
                                  : null
                                )

                                field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                              }
                            } : {},

                            try(statement.ip_set_reference_statement, null) != null ? {
                              ip_set_reference_statement = {
                                arn = (
                                  try(statement.ip_set_reference_statement.arn, null) != null
                                  ? statement.ip_set_reference_statement.arn
                                  : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                  ? module.ip_set[
                                    statement.ip_set_reference_statement.ip_set_custom_name
                                  ].arn
                                  : null
                                )

                                ip_set_forwarded_ip_config = try(
                                  statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                  null
                                )
                              }
                            } : {},

                            try(statement.and_statement, null) != null ? {
                              and_statement = merge(
                                statement.and_statement,
                                {
                                  statement = [
                                    for statement in statement.and_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.or_statement, null) != null ? {
                              or_statement = merge(
                                statement.or_statement,
                                {
                                  statement = [
                                    for statement in statement.or_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.not_statement, null) != null ? {
                              not_statement = {
                                statement = merge(
                                  try(statement.not_statement.statement, statement.not_statement),

                                  try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn, null) != null
                                        ? try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.arn
                                        : try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = try(statement.not_statement.statement, statement.not_statement).regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn, null) != null
                                        ? try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.arn
                                        : try(try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        try(statement.not_statement.statement, statement.not_statement).ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              }
                            } : {}
                          )
                        ]
                      }
                    )
                  } : {},

                  try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement, null) != null ? {
                    not_statement = {
                      statement = merge(
                        rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement,

                        try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                          regex_pattern_set_reference_statement = {
                            arn = (
                              try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                              ? rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                              : try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                              ? module.regex_pattern_set[
                                rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                              ].arn
                              : null
                            )

                            field_to_match                = try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                            pre_parse_text_transformation = try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                            text_transformation           = rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                          }
                        } : {},

                        try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                          ip_set_reference_statement = {
                            arn = (
                              try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                              ? rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.arn
                              : try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                              ? module.ip_set[
                                rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                              ].arn
                              : null
                            )

                            ip_set_forwarded_ip_config = try(
                              rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                              null
                            )
                          }
                        } : {},

                        try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.and_statement, null) != null ? {
                          and_statement = merge(
                            rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.and_statement,
                            {
                              statement = [
                                for statement in rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.and_statement.statement : merge(
                                  statement,

                                  try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                        ? statement.regex_pattern_set_reference_statement.arn
                                        : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(statement.ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(statement.ip_set_reference_statement.arn, null) != null
                                        ? statement.ip_set_reference_statement.arn
                                        : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          statement.ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              ]
                            }
                          )
                        } : {},

                        try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.or_statement, null) != null ? {
                          or_statement = merge(
                            rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.or_statement,
                            {
                              statement = [
                                for statement in rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.or_statement.statement : merge(
                                  statement,

                                  try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                        ? statement.regex_pattern_set_reference_statement.arn
                                        : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(statement.ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(statement.ip_set_reference_statement.arn, null) != null
                                        ? statement.ip_set_reference_statement.arn
                                        : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          statement.ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              ]
                            }
                          )
                        } : {},

                        try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement, null) != null ? {
                          not_statement = {
                            statement = merge(
                              try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement),

                              try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement, null) != null ? {
                                regex_pattern_set_reference_statement = {
                                  arn = (
                                    try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement.arn, null) != null
                                    ? try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement.arn
                                    : try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                    ? module.regex_pattern_set[
                                      try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  field_to_match                = try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement.field_to_match, null)
                                  pre_parse_text_transformation = try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                  text_transformation           = try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).regex_pattern_set_reference_statement.text_transformation
                                }
                              } : {},

                              try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).ip_set_reference_statement, null) != null ? {
                                ip_set_reference_statement = {
                                  arn = (
                                    try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).ip_set_reference_statement.arn, null) != null
                                    ? try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).ip_set_reference_statement.arn
                                    : try(try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).ip_set_reference_statement.ip_set_custom_name, null) != null
                                    ? module.ip_set[
                                      try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).ip_set_reference_statement.ip_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  ip_set_forwarded_ip_config = try(
                                    try(rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement.statement, rule.statement.managed_rule_group_statement.scope_down_statement.not_statement.statement.not_statement).ip_set_reference_statement.ip_set_forwarded_ip_config,
                                    null
                                  )
                                }
                              } : {}
                            )
                          }
                        } : {}
                      )
                    }
                  } : {}
                )
              } : {}
            )
          } : {},

          try(rule.statement.rate_based_statement, null) != null ? {
            rate_based_statement = merge(
              rule.statement.rate_based_statement,
              try(rule.statement.rate_based_statement.scope_down_statement, null) != null ? {
                scope_down_statement = merge(
                  rule.statement.rate_based_statement.scope_down_statement,

                  try(rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement, null) != null ? {
                    regex_pattern_set_reference_statement = {
                      arn = (
                        try(rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement.arn, null) != null
                        ? rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement.arn
                        : try(rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                        ? module.regex_pattern_set[
                          rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                        ].arn
                        : null
                      )

                      field_to_match                = try(rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement.field_to_match, null)
                      pre_parse_text_transformation = try(rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                      text_transformation           = rule.statement.rate_based_statement.scope_down_statement.regex_pattern_set_reference_statement.text_transformation
                    }
                  } : {},

                  try(rule.statement.rate_based_statement.scope_down_statement.ip_set_reference_statement, null) != null ? {
                    ip_set_reference_statement = {
                      arn = (
                        try(rule.statement.rate_based_statement.scope_down_statement.ip_set_reference_statement.arn, null) != null
                        ? rule.statement.rate_based_statement.scope_down_statement.ip_set_reference_statement.arn
                        : try(rule.statement.rate_based_statement.scope_down_statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                        ? module.ip_set[
                          rule.statement.rate_based_statement.scope_down_statement.ip_set_reference_statement.ip_set_custom_name
                        ].arn
                        : null
                      )

                      ip_set_forwarded_ip_config = try(
                        rule.statement.rate_based_statement.scope_down_statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                        null
                      )
                    }
                  } : {},

                  try(rule.statement.rate_based_statement.scope_down_statement.and_statement, null) != null ? {
                    and_statement = merge(
                      rule.statement.rate_based_statement.scope_down_statement.and_statement,
                      {
                        statement = [
                          for statement in rule.statement.rate_based_statement.scope_down_statement.and_statement.statement : merge(
                            statement,

                            try(statement.regex_pattern_set_reference_statement, null) != null ? {
                              regex_pattern_set_reference_statement = {
                                arn = (
                                  try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                  ? statement.regex_pattern_set_reference_statement.arn
                                  : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                  ? module.regex_pattern_set[
                                    statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                  ].arn
                                  : null
                                )

                                field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                              }
                            } : {},

                            try(statement.ip_set_reference_statement, null) != null ? {
                              ip_set_reference_statement = {
                                arn = (
                                  try(statement.ip_set_reference_statement.arn, null) != null
                                  ? statement.ip_set_reference_statement.arn
                                  : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                  ? module.ip_set[
                                    statement.ip_set_reference_statement.ip_set_custom_name
                                  ].arn
                                  : null
                                )

                                ip_set_forwarded_ip_config = try(
                                  statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                  null
                                )
                              }
                            } : {},

                            try(statement.and_statement, null) != null ? {
                              and_statement = merge(
                                statement.and_statement,
                                {
                                  statement = [
                                    for statement in statement.and_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.or_statement, null) != null ? {
                              or_statement = merge(
                                statement.or_statement,
                                {
                                  statement = [
                                    for statement in statement.or_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.not_statement, null) != null ? {
                              not_statement = {
                                statement = merge(
                                  statement.not_statement.statement,

                                  try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                        ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                        : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                        ? statement.not_statement.statement.ip_set_reference_statement.arn
                                        : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              }
                            } : {}
                          )
                        ]
                      }
                    )
                  } : {},

                  try(rule.statement.rate_based_statement.scope_down_statement.or_statement, null) != null ? {
                    or_statement = merge(
                      rule.statement.rate_based_statement.scope_down_statement.or_statement,
                      {
                        statement = [
                          for statement in rule.statement.rate_based_statement.scope_down_statement.or_statement.statement : merge(
                            statement,

                            try(statement.regex_pattern_set_reference_statement, null) != null ? {
                              regex_pattern_set_reference_statement = {
                                arn = (
                                  try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                  ? statement.regex_pattern_set_reference_statement.arn
                                  : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                  ? module.regex_pattern_set[
                                    statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                  ].arn
                                  : null
                                )

                                field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                              }
                            } : {},

                            try(statement.ip_set_reference_statement, null) != null ? {
                              ip_set_reference_statement = {
                                arn = (
                                  try(statement.ip_set_reference_statement.arn, null) != null
                                  ? statement.ip_set_reference_statement.arn
                                  : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                  ? module.ip_set[
                                    statement.ip_set_reference_statement.ip_set_custom_name
                                  ].arn
                                  : null
                                )

                                ip_set_forwarded_ip_config = try(
                                  statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                  null
                                )
                              }
                            } : {},

                            try(statement.and_statement, null) != null ? {
                              and_statement = merge(
                                statement.and_statement,
                                {
                                  statement = [
                                    for statement in statement.and_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.or_statement, null) != null ? {
                              or_statement = merge(
                                statement.or_statement,
                                {
                                  statement = [
                                    for statement in statement.or_statement.statement : merge(
                                      statement,

                                      try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                        regex_pattern_set_reference_statement = {
                                          arn = (
                                            try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                            ? statement.regex_pattern_set_reference_statement.arn
                                            : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                            ? module.regex_pattern_set[
                                              statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                          pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                          text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                        }
                                      } : {},

                                      try(statement.ip_set_reference_statement, null) != null ? {
                                        ip_set_reference_statement = {
                                          arn = (
                                            try(statement.ip_set_reference_statement.arn, null) != null
                                            ? statement.ip_set_reference_statement.arn
                                            : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                            ? module.ip_set[
                                              statement.ip_set_reference_statement.ip_set_custom_name
                                            ].arn
                                            : null
                                          )

                                          ip_set_forwarded_ip_config = try(
                                            statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                            null
                                          )
                                        }
                                      } : {}
                                    )
                                  ]
                                }
                              )
                            } : {},

                            try(statement.not_statement, null) != null ? {
                              not_statement = {
                                statement = merge(
                                  statement.not_statement.statement,

                                  try(statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                        ? statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                        : try(statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                        ? statement.not_statement.statement.ip_set_reference_statement.arn
                                        : try(statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              }
                            } : {}
                          )
                        ]
                      }
                    )
                  } : {},

                  try(rule.statement.rate_based_statement.scope_down_statement.not_statement, null) != null ? {
                    not_statement = {
                      statement = merge(
                        rule.statement.rate_based_statement.scope_down_statement.not_statement.statement,

                        try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                          regex_pattern_set_reference_statement = {
                            arn = (
                              try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                              ? rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                              : try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                              ? module.regex_pattern_set[
                                rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                              ].arn
                              : null
                            )

                            field_to_match                = try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                            pre_parse_text_transformation = try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                            text_transformation           = rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                          }
                        } : {},

                        try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                          ip_set_reference_statement = {
                            arn = (
                              try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                              ? rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.arn
                              : try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                              ? module.ip_set[
                                rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                              ].arn
                              : null
                            )

                            ip_set_forwarded_ip_config = try(
                              rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                              null
                            )
                          }
                        } : {},

                        try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.and_statement, null) != null ? {
                          and_statement = merge(
                            rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.and_statement,
                            {
                              statement = [
                                for statement in rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.and_statement.statement : merge(
                                  statement,

                                  try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                        ? statement.regex_pattern_set_reference_statement.arn
                                        : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(statement.ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(statement.ip_set_reference_statement.arn, null) != null
                                        ? statement.ip_set_reference_statement.arn
                                        : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          statement.ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              ]
                            }
                          )
                        } : {},

                        try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.or_statement, null) != null ? {
                          or_statement = merge(
                            rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.or_statement,
                            {
                              statement = [
                                for statement in rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.or_statement.statement : merge(
                                  statement,

                                  try(statement.regex_pattern_set_reference_statement, null) != null ? {
                                    regex_pattern_set_reference_statement = {
                                      arn = (
                                        try(statement.regex_pattern_set_reference_statement.arn, null) != null
                                        ? statement.regex_pattern_set_reference_statement.arn
                                        : try(statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                        ? module.regex_pattern_set[
                                          statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      field_to_match                = try(statement.regex_pattern_set_reference_statement.field_to_match, null)
                                      pre_parse_text_transformation = try(statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                      text_transformation           = statement.regex_pattern_set_reference_statement.text_transformation
                                    }
                                  } : {},

                                  try(statement.ip_set_reference_statement, null) != null ? {
                                    ip_set_reference_statement = {
                                      arn = (
                                        try(statement.ip_set_reference_statement.arn, null) != null
                                        ? statement.ip_set_reference_statement.arn
                                        : try(statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                        ? module.ip_set[
                                          statement.ip_set_reference_statement.ip_set_custom_name
                                        ].arn
                                        : null
                                      )

                                      ip_set_forwarded_ip_config = try(
                                        statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                        null
                                      )
                                    }
                                  } : {}
                                )
                              ]
                            }
                          )
                        } : {},

                        try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement, null) != null ? {
                          not_statement = {
                            statement = merge(
                              rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement,

                              try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement, null) != null ? {
                                regex_pattern_set_reference_statement = {
                                  arn = (
                                    try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.arn, null) != null
                                    ? rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.arn
                                    : try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name, null) != null
                                    ? module.regex_pattern_set[
                                      rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.regex_pattern_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  field_to_match                = try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.field_to_match, null)
                                  pre_parse_text_transformation = try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.pre_parse_text_transformation, null)
                                  text_transformation           = rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.regex_pattern_set_reference_statement.text_transformation
                                }
                              } : {},

                              try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.ip_set_reference_statement, null) != null ? {
                                ip_set_reference_statement = {
                                  arn = (
                                    try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.arn, null) != null
                                    ? rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.arn
                                    : try(rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name, null) != null
                                    ? module.ip_set[
                                      rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_custom_name
                                    ].arn
                                    : null
                                  )

                                  ip_set_forwarded_ip_config = try(
                                    rule.statement.rate_based_statement.scope_down_statement.not_statement.statement.not_statement.statement.ip_set_reference_statement.ip_set_forwarded_ip_config,
                                    null
                                  )
                                }
                              } : {}
                            )
                          }
                        } : {}
                      )
                    }
                  } : {}
                )
              } : {}
            )
          } : {}
        )
      }
    )
  ]
  scope             = var.web_acl.scope
  token_domains     = lookup(var.web_acl, "token_domains", null)
  visibility_config = var.web_acl.visibility_config

  tags = lookup(var.web_acl, "tags", null)
}

module "web_acl_association" {
  source = "../resources/web_acl_association"

  for_each = var.web_acl_associations

  region       = lookup(each.value, "region", null)
  resource_arn = each.value.resource_arn
  web_acl_arn  = try(each.value.web_acl_arn, null) != null ? each.value.web_acl_arn : module.web_acl[0].arn

  timeouts = lookup(each.value, "timeouts", null)
}

module "web_acl_logging_configuration" {
  source = "../resources/web_acl_logging_configuration"

  count = var.web_acl_logging_configuration != null ? 1 : 0

  region                  = try(var.web_acl_logging_configuration.region, null) != null ? var.web_acl_logging_configuration.region : var.web_acl_logging_configuration.resource_arn == null ? try(var.web_acl.region, null) : null
  log_destination_configs = var.web_acl_logging_configuration.log_destination_configs
  resource_arn            = try(var.web_acl_logging_configuration.resource_arn, null) != null ? var.web_acl_logging_configuration.resource_arn : module.web_acl[0].arn
  logging_filter          = lookup(var.web_acl_logging_configuration, "logging_filter", null)
  redacted_fields         = lookup(var.web_acl_logging_configuration, "redacted_fields", null)
}

module "ip_set" {
  source = "../resources/ip_set"

  for_each = var.ip_sets

  region             = lookup(each.value, "region", null)
  addresses          = lookup(each.value, "addresses", null)
  description        = lookup(each.value, "description", null)
  ip_address_version = each.value.ip_address_version
  name               = lookup(each.value, "name", null)
  name_prefix        = lookup(each.value, "name_prefix", null)
  scope              = each.value.scope

  tags = lookup(each.value, "tags", null)
}

module "regex_pattern_set" {
  source = "../resources/regex_pattern_set"

  for_each = var.regex_pattern_sets

  region             = lookup(each.value, "region", null)
  description        = lookup(each.value, "description", null)
  name               = lookup(each.value, "name", null)
  name_prefix        = lookup(each.value, "name_prefix", null)
  regular_expression = lookup(each.value, "regular_expression", null)
  scope              = each.value.scope

  tags = lookup(each.value, "tags", null)
}
