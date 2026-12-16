variable "log_analytics_solutions" {
  description = <<EOT
Map of log_analytics_solutions, attributes below
Required:
    - location
    - resource_group_name
    - solution_name
    - workspace_name
    - workspace_resource_id
    - plan (block):
        - product (required)
        - promotion_code (optional)
        - publisher (required)
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location              = string
    resource_group_name   = string
    solution_name         = string
    workspace_name        = string
    workspace_resource_id = string
    tags                  = optional(map(string))
    plan = object({
      product        = string
      promotion_code = optional(string)
      publisher      = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        length(v.solution_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        (can(regex("^[A-Za-z0-9][A-Za-z0-9-]+[A-Za-z0-9]$", v.workspace_name))) && (length(v.workspace_name) >= 4 && length(v.workspace_name) <= 63)
      )
    ])
    error_message = "all of: can only contain alphabet, number, and '-' character, and cannot use '-' as the start and end of the name; must be between 4 and 63 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.log_analytics_solutions : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

