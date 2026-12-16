variable "lb_rule_lookup" {
  description = <<EOT
Map of lb_rule_lookup, attributes below
Required:
    - loadbalancer_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    loadbalancer_id = string
    name            = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.lb_rule_lookup : (
        (can(regex("^[a-zA-Z_0-9.-]+$", v.name))) && (length(v.name) >= 1 && length(v.name) <= 80) && (can(regex("[a-zA-Z0-9_]$", v.name))) && (can(regex("^[a-zA-Z0-9]", v.name)))
      )
    ])
    error_message = "all of: only word characters, numbers, underscores, periods, and hyphens allowed; must be between 1 and 80 characters; must end with a word character, number, or underscore; must start with a word character or number"
  }
  validation {
    condition = alltrue([
      for k, v in var.lb_rule_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.loadbalancer_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

