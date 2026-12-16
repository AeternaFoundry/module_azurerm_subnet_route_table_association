variable "subnet_route_table_associations" {
  description = <<EOT
Map of subnet_route_table_associations, attributes below
Required:
    - route_table_id
    - subnet_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    route_table_id = string
    subnet_id      = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.subnet_route_table_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.subnet_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.subnet_route_table_associations : (
        can(regex("^(/[^/]+/[^/]+)+$", v.route_table_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

