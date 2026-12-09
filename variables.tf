variable "servicecatalog_portfolio_shares" {
  description = <<EOT
Map of servicecatalog_portfolio_shares, attributes below
Required:
    - portfolio_id
    - principal_id
    - type
Optional:
    - accept_language
    - region
    - share_principals
    - share_tag_options
    - wait_for_acceptance
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    portfolio_id        = string
    principal_id        = string
    type                = string
    accept_language     = optional(string)
    region              = optional(string)
    share_principals    = optional(bool)
    share_tag_options   = optional(bool)
    wait_for_acceptance = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_portfolio_shares : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

