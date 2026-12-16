variable "bot_service_azure_bots" {
  description = <<EOT
Map of bot_service_azure_bots, attributes below
Required:
    - location
    - microsoft_app_id
    - microsoft_app_type
    - name
    - resource_group_name
    - sku
Optional:
    - cmk_key_vault_key_url
    - developer_app_insights_api_key
    - developer_app_insights_api_key_key_vault_id (with developer_app_insights_api_key_key_vault_secret_name, reads developer_app_insights_api_key from Key Vault instead)
    - developer_app_insights_api_key_key_vault_secret_name (with developer_app_insights_api_key_key_vault_id, reads developer_app_insights_api_key from Key Vault instead)
    - developer_app_insights_application_id
    - developer_app_insights_key
    - display_name
    - endpoint
    - icon_url
    - local_authentication_enabled
    - luis_app_ids
    - luis_key
    - luis_key_key_vault_id (with luis_key_key_vault_secret_name, reads luis_key from Key Vault instead)
    - luis_key_key_vault_secret_name (with luis_key_key_vault_id, reads luis_key from Key Vault instead)
    - microsoft_app_msi_id
    - microsoft_app_tenant_id
    - public_network_access_enabled
    - streaming_endpoint_enabled
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                                             = string
    microsoft_app_id                                     = string
    microsoft_app_type                                   = string
    name                                                 = string
    resource_group_name                                  = string
    sku                                                  = string
    cmk_key_vault_key_url                                = optional(string)
    developer_app_insights_api_key                       = optional(string)
    developer_app_insights_api_key_key_vault_id          = optional(string)
    developer_app_insights_api_key_key_vault_secret_name = optional(string)
    developer_app_insights_application_id                = optional(string)
    developer_app_insights_key                           = optional(string)
    display_name                                         = optional(string)
    endpoint                                             = optional(string)
    icon_url                                             = optional(string)
    local_authentication_enabled                         = optional(bool)
    luis_app_ids                                         = optional(list(string))
    luis_key                                             = optional(string)
    luis_key_key_vault_id                                = optional(string)
    luis_key_key_vault_secret_name                       = optional(string)
    microsoft_app_msi_id                                 = optional(string)
    microsoft_app_tenant_id                              = optional(string)
    public_network_access_enabled                        = optional(bool)
    streaming_endpoint_enabled                           = optional(bool)
    tags                                                 = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        (v.developer_app_insights_api_key_key_vault_id == null) == (v.developer_app_insights_api_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both developer_app_insights_api_key_key_vault_id and developer_app_insights_api_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        (v.luis_key_key_vault_id == null) == (v.luis_key_key_vault_secret_name == null)
      )
    ])
    error_message = "must set both luis_key_key_vault_id and luis_key_key_vault_secret_name, or neither"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        contains(["F0", "S1"], v.sku)
      )
    ])
    error_message = "must be one of: \"F0\", \"S1\""
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.microsoft_app_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.endpoint == null || (length(v.endpoint) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.developer_app_insights_key == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.developer_app_insights_key)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.developer_app_insights_api_key == null || (length(v.developer_app_insights_api_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.developer_app_insights_application_id == null || (length(v.developer_app_insights_application_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.microsoft_app_msi_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.microsoft_app_msi_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.microsoft_app_tenant_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.microsoft_app_tenant_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        contains(["MultiTenant", "SingleTenant", "UserAssignedMSI"], v.microsoft_app_type)
      )
    ])
    error_message = "must be one of: \"MultiTenant\", \"SingleTenant\", \"UserAssignedMSI\""
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.luis_app_ids == null || (alltrue([for x in v.luis_app_ids : can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", x))]))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.luis_key == null || (length(v.luis_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.icon_url == null || (length(v.icon_url) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.bot_service_azure_bots : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

