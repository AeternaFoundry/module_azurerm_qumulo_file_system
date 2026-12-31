variable "qumulo_file_systems" {
  description = <<EOT
Map of qumulo_file_systems, attributes below
Required:
    - admin_password (or both of the two fields below)
    - admin_password_key_vault_id (with admin_password_key_vault_secret_name, reads admin_password from Key Vault instead)
    - admin_password_key_vault_secret_name (with admin_password_key_vault_id, reads admin_password from Key Vault instead)
    - email
    - location
    - name
    - resource_group_name
    - storage_sku
    - subnet_id
    - zone
Optional:
    - offer_id
    - plan_id
    - publisher_id
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    admin_password                       = optional(string)
    admin_password_key_vault_id          = optional(string)
    admin_password_key_vault_secret_name = optional(string)
    email                                = string
    location                             = string
    name                                 = string
    resource_group_name                  = string
    storage_sku                          = string
    subnet_id                            = string
    zone                                 = string
    offer_id                             = optional(string)
    plan_id                              = optional(string)
    publisher_id                         = optional(string)
    tags                                 = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        v.admin_password != null || (v.admin_password_key_vault_id != null && v.admin_password_key_vault_secret_name != null)
      )
    ])
    error_message = "must set admin_password, or both admin_password_key_vault_id and admin_password_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        (v.admin_password_key_vault_id == null) == (v.admin_password_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both admin_password_key_vault_id and admin_password_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9-]{0,13}[a-zA-Z0-9]$", v.name))
      )
    ])
    error_message = "must be between 2 and 15 characters in length, must not begin or end with a hyphen and may only contain alphanumeric characters and hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        v.admin_password == null || (length(v.admin_password) >= 8)
      )
    ])
    error_message = "[from validate.ValidatePasswordComplexity: invalid when len(value) < 8]"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        contains(["Cold_LRS", "Hot_LRS", "Hot_ZRS"], v.storage_sku)
      )
    ])
    error_message = "must be one of: \"Cold_LRS\", \"Hot_LRS\", \"Hot_ZRS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        can(regex("^(/[^/]+/[^/]+)+$", v.subnet_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        length(v.zone) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        v.offer_id == null || (length(v.offer_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        v.plan_id == null || (length(v.plan_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        v.publisher_id == null || (length(v.publisher_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.qumulo_file_systems : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

