variable "data_factory_trigger_schedule_lookup" {
  description = <<EOT
Map of data_factory_trigger_schedule_lookup, attributes below
Required:
    - data_factory_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    data_factory_id = string
    name            = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_schedule_lookup : (
        can(regex("^[A-Za-z0-9_][^<>*#.%&:\\\\+?/]*$", v.name))
      )
    ])
    error_message = "invalid name, see https://docs.microsoft.com/azure/data-factory/naming-rules"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_factory_trigger_schedule_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.data_factory_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

