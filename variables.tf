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
    error_message = "invalid name, see https://docs.microsoft.com/en-us/azure/data-factory/naming-rules"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

