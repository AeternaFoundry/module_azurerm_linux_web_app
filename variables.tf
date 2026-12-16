variable "linux_web_apps" {
  description = <<EOT
Map of linux_web_apps, attributes below
Required:
    - location
    - name
    - resource_group_name
    - service_plan_id
    - site_config (block):
        - always_on (optional)
        - api_definition_url (optional)
        - api_management_api_id (optional)
        - app_command_line (optional)
        - application_stack (optional, block):
            - docker_image_name (optional)
            - docker_registry_password (optional)
            - docker_registry_url (optional)
            - docker_registry_username (optional)
            - dotnet_version (optional)
            - go_version (optional)
            - java_server (optional)
            - java_server_version (optional)
            - java_version (optional)
            - node_version (optional)
            - php_version (optional)
            - python_version (optional)
        - auto_heal_setting (optional, block):
            - action (optional, block):
                - action_type (required)
                - minimum_process_execution_time (optional)
            - trigger (optional, block):
                - requests (optional, block):
                    - count (required)
                    - interval (required)
                - slow_request (optional, block):
                    - count (required)
                    - interval (required)
                    - time_taken (required)
                - slow_request_with_path (optional, block):
                    - count (required)
                    - interval (required)
                    - path (optional)
                    - time_taken (required)
                - status_code (optional, block):
                    - count (required)
                    - interval (required)
                    - path (optional)
                    - status_code_range (required)
                    - sub_status (optional)
                    - win32_status_code (optional)
        - container_registry_managed_identity_client_id (optional)
        - container_registry_use_managed_identity (optional)
        - cors (optional, block):
            - allowed_origins (optional)
            - support_credentials (optional)
        - default_documents (optional)
        - ftps_state (optional)
        - health_check_eviction_time_in_min (optional)
        - health_check_path (optional)
        - http2_enabled (optional)
        - ip_restriction (optional, block):
            - action (optional)
            - description (optional)
            - headers (optional, block):
                - x_azure_fdid (optional)
                - x_fd_health_probe (optional)
                - x_forwarded_for (optional)
                - x_forwarded_host (optional)
            - ip_address (optional)
            - name (optional)
            - priority (optional)
            - service_tag (optional)
            - virtual_network_subnet_id (optional)
        - ip_restriction_default_action (optional)
        - load_balancing_mode (optional)
        - local_mysql_enabled (optional)
        - managed_pipeline_mode (optional)
        - minimum_tls_cipher_suite (optional)
        - minimum_tls_version (optional)
        - remote_debugging_enabled (optional)
        - remote_debugging_version (optional)
        - scm_ip_restriction (optional, block):
            - action (optional)
            - description (optional)
            - headers (optional, block):
                - x_azure_fdid (optional)
                - x_fd_health_probe (optional)
                - x_forwarded_for (optional)
                - x_forwarded_host (optional)
            - ip_address (optional)
            - name (optional)
            - priority (optional)
            - service_tag (optional)
            - virtual_network_subnet_id (optional)
        - scm_ip_restriction_default_action (optional)
        - scm_minimum_tls_version (optional)
        - scm_use_main_ip_restriction (optional)
        - use_32_bit_worker (optional)
        - vnet_route_all_enabled (optional)
        - websockets_enabled (optional)
        - worker_count (optional)
Optional:
    - app_settings
    - client_affinity_enabled
    - client_certificate_enabled
    - client_certificate_exclusion_paths
    - client_certificate_mode
    - enabled
    - end_to_end_tls_encryption_enabled
    - ftp_publish_basic_authentication_enabled
    - https_only
    - key_vault_reference_identity_id
    - public_network_access_enabled
    - tags
    - virtual_network_backup_restore_enabled
    - virtual_network_subnet_id
    - vnet_image_pull_enabled
    - webdeploy_publish_basic_authentication_enabled
    - zip_deploy_file
    - auth_settings (block):
        - active_directory (optional, block):
            - allowed_audiences (optional)
            - client_id (required)
            - client_secret (optional)
            - client_secret_setting_name (optional)
        - additional_login_parameters (optional)
        - allowed_external_redirect_urls (optional)
        - default_provider (optional)
        - enabled (required)
        - facebook (optional, block):
            - app_id (required)
            - app_secret (optional)
            - app_secret_setting_name (optional)
            - oauth_scopes (optional)
        - github (optional, block):
            - client_id (required)
            - client_secret (optional)
            - client_secret_setting_name (optional)
            - oauth_scopes (optional)
        - google (optional, block):
            - client_id (required)
            - client_secret (optional)
            - client_secret_setting_name (optional)
            - oauth_scopes (optional)
        - issuer (optional)
        - microsoft (optional, block):
            - client_id (required)
            - client_secret (optional)
            - client_secret_setting_name (optional)
            - oauth_scopes (optional)
        - runtime_version (optional)
        - token_refresh_extension_hours (optional)
        - token_store_enabled (optional)
        - twitter (optional, block):
            - consumer_key (required)
            - consumer_secret (optional)
            - consumer_secret_setting_name (optional)
        - unauthenticated_client_action (optional)
    - auth_settings_v2 (block):
        - active_directory_v2 (optional, block):
            - allowed_applications (optional)
            - allowed_audiences (optional)
            - allowed_groups (optional)
            - allowed_identities (optional)
            - client_id (required)
            - client_secret_certificate_thumbprint (optional)
            - client_secret_setting_name (optional)
            - jwt_allowed_client_applications (optional)
            - jwt_allowed_groups (optional)
            - login_parameters (optional)
            - tenant_auth_endpoint (required)
            - www_authentication_disabled (optional)
        - apple_v2 (optional, block):
            - client_id (required)
            - client_secret_setting_name (required)
        - auth_enabled (optional)
        - azure_static_web_app_v2 (optional, block):
            - client_id (required)
        - config_file_path (optional)
        - custom_oidc_v2 (optional, block):
            - client_id (required)
            - name (required)
            - name_claim_type (optional)
            - openid_configuration_endpoint (required)
            - scopes (optional)
        - default_provider (optional)
        - excluded_paths (optional)
        - facebook_v2 (optional, block):
            - app_id (required)
            - app_secret_setting_name (required)
            - graph_api_version (optional)
            - login_scopes (optional)
        - forward_proxy_convention (optional)
        - forward_proxy_custom_host_header_name (optional)
        - forward_proxy_custom_scheme_header_name (optional)
        - github_v2 (optional, block):
            - client_id (required)
            - client_secret_setting_name (required)
            - login_scopes (optional)
        - google_v2 (optional, block):
            - allowed_audiences (optional)
            - client_id (required)
            - client_secret_setting_name (required)
            - login_scopes (optional)
        - http_route_api_prefix (optional)
        - login (required, block):
            - allowed_external_redirect_urls (optional)
            - cookie_expiration_convention (optional)
            - cookie_expiration_time (optional)
            - logout_endpoint (optional)
            - nonce_expiration_time (optional)
            - preserve_url_fragments_for_logins (optional)
            - token_refresh_extension_time (optional)
            - token_store_enabled (optional)
            - token_store_path (optional)
            - token_store_sas_setting_name (optional)
            - validate_nonce (optional)
        - microsoft_v2 (optional, block):
            - allowed_audiences (optional)
            - client_id (required)
            - client_secret_setting_name (required)
            - login_scopes (optional)
        - require_authentication (optional)
        - require_https (optional)
        - runtime_version (optional)
        - twitter_v2 (optional, block):
            - consumer_key (required)
            - consumer_secret_setting_name (required)
        - unauthenticated_action (optional)
    - backup (block):
        - enabled (optional)
        - name (required)
        - schedule (required, block):
            - frequency_interval (required)
            - frequency_unit (required)
            - keep_at_least_one_backup (optional)
            - retention_period_days (optional)
            - start_time (optional)
        - storage_account_url (required)
    - connection_string (block):
        - name (required)
        - type (required)
        - value (required)
    - identity (block):
        - identity_ids (optional)
        - type (required)
    - logs (block):
        - application_logs (optional, block):
            - azure_blob_storage (optional, block):
                - level (required)
                - retention_in_days (required)
                - sas_url (required)
            - file_system_level (required)
        - detailed_error_messages (optional)
        - failed_request_tracing (optional)
        - http_logs (optional, block):
            - azure_blob_storage (optional, block):
                - retention_in_days (optional)
                - sas_url (required)
            - file_system (optional, block):
                - retention_in_days (required)
                - retention_in_mb (required)
    - sticky_settings (block):
        - app_setting_names (optional)
        - connection_string_names (optional)
    - storage_account (block):
        - access_key (required)
        - account_name (required)
        - mount_path (optional)
        - name (required)
        - share_name (required)
        - type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location                                       = string
    name                                           = string
    resource_group_name                            = string
    service_plan_id                                = string
    app_settings                                   = optional(map(string))
    client_affinity_enabled                        = optional(bool)
    client_certificate_enabled                     = optional(bool)
    client_certificate_exclusion_paths             = optional(string)
    client_certificate_mode                        = optional(string)
    enabled                                        = optional(bool)
    end_to_end_tls_encryption_enabled              = optional(bool)
    ftp_publish_basic_authentication_enabled       = optional(bool)
    https_only                                     = optional(bool)
    key_vault_reference_identity_id                = optional(string)
    public_network_access_enabled                  = optional(bool)
    tags                                           = optional(map(string))
    virtual_network_backup_restore_enabled         = optional(bool)
    virtual_network_subnet_id                      = optional(string)
    vnet_image_pull_enabled                        = optional(bool)
    webdeploy_publish_basic_authentication_enabled = optional(bool)
    zip_deploy_file                                = optional(string)
    site_config = object({
      always_on             = optional(bool)
      api_definition_url    = optional(string)
      api_management_api_id = optional(string)
      app_command_line      = optional(string)
      application_stack = optional(object({
        docker_image_name        = optional(string)
        docker_registry_password = optional(string)
        docker_registry_url      = optional(string)
        docker_registry_username = optional(string)
        dotnet_version           = optional(string)
        go_version               = optional(string)
        java_server              = optional(string)
        java_server_version      = optional(string)
        java_version             = optional(string)
        node_version             = optional(string)
        php_version              = optional(string)
        python_version           = optional(string)
      }))
      auto_heal_setting = optional(object({
        action = optional(object({
          action_type                    = string
          minimum_process_execution_time = optional(string)
        }))
        trigger = optional(object({
          requests = optional(object({
            count    = number
            interval = string
          }))
          slow_request = optional(object({
            count      = number
            interval   = string
            time_taken = string
          }))
          slow_request_with_path = optional(list(object({
            count      = number
            interval   = string
            path       = optional(string)
            time_taken = string
          })))
          status_code = optional(list(object({
            count             = number
            interval          = string
            path              = optional(string)
            status_code_range = string
            sub_status        = optional(number)
            win32_status_code = optional(number)
          })))
        }))
      }))
      container_registry_managed_identity_client_id = optional(string)
      container_registry_use_managed_identity       = optional(bool)
      cors = optional(object({
        allowed_origins     = optional(set(string))
        support_credentials = optional(bool)
      }))
      default_documents                 = optional(list(string))
      ftps_state                        = optional(string)
      health_check_eviction_time_in_min = optional(number)
      health_check_path                 = optional(string)
      http2_enabled                     = optional(bool)
      ip_restriction = optional(list(object({
        action      = optional(string)
        description = optional(string)
        headers = optional(list(object({
          x_azure_fdid      = optional(list(string))
          x_fd_health_probe = optional(list(string))
          x_forwarded_for   = optional(list(string))
          x_forwarded_host  = optional(list(string))
        })))
        ip_address                = optional(string)
        name                      = optional(string)
        priority                  = optional(number)
        service_tag               = optional(string)
        virtual_network_subnet_id = optional(string)
      })))
      ip_restriction_default_action = optional(string)
      load_balancing_mode           = optional(string)
      local_mysql_enabled           = optional(bool)
      managed_pipeline_mode         = optional(string)
      minimum_tls_cipher_suite      = optional(string)
      minimum_tls_version           = optional(string)
      remote_debugging_enabled      = optional(bool)
      remote_debugging_version      = optional(string)
      scm_ip_restriction = optional(list(object({
        action      = optional(string)
        description = optional(string)
        headers = optional(list(object({
          x_azure_fdid      = optional(list(string))
          x_fd_health_probe = optional(list(string))
          x_forwarded_for   = optional(list(string))
          x_forwarded_host  = optional(list(string))
        })))
        ip_address                = optional(string)
        name                      = optional(string)
        priority                  = optional(number)
        service_tag               = optional(string)
        virtual_network_subnet_id = optional(string)
      })))
      scm_ip_restriction_default_action = optional(string)
      scm_minimum_tls_version           = optional(string)
      scm_use_main_ip_restriction       = optional(bool)
      use_32_bit_worker                 = optional(bool)
      vnet_route_all_enabled            = optional(bool)
      websockets_enabled                = optional(bool)
      worker_count                      = optional(number)
    })
    auth_settings = optional(object({
      active_directory = optional(object({
        allowed_audiences          = optional(list(string))
        client_id                  = string
        client_secret              = optional(string)
        client_secret_setting_name = optional(string)
      }))
      additional_login_parameters    = optional(map(string))
      allowed_external_redirect_urls = optional(list(string))
      default_provider               = optional(string)
      enabled                        = bool
      facebook = optional(object({
        app_id                  = string
        app_secret              = optional(string)
        app_secret_setting_name = optional(string)
        oauth_scopes            = optional(list(string))
      }))
      github = optional(object({
        client_id                  = string
        client_secret              = optional(string)
        client_secret_setting_name = optional(string)
        oauth_scopes               = optional(list(string))
      }))
      google = optional(object({
        client_id                  = string
        client_secret              = optional(string)
        client_secret_setting_name = optional(string)
        oauth_scopes               = optional(list(string))
      }))
      issuer = optional(string)
      microsoft = optional(object({
        client_id                  = string
        client_secret              = optional(string)
        client_secret_setting_name = optional(string)
        oauth_scopes               = optional(list(string))
      }))
      runtime_version               = optional(string)
      token_refresh_extension_hours = optional(number)
      token_store_enabled           = optional(bool)
      twitter = optional(object({
        consumer_key                 = string
        consumer_secret              = optional(string)
        consumer_secret_setting_name = optional(string)
      }))
      unauthenticated_client_action = optional(string)
    }))
    auth_settings_v2 = optional(object({
      active_directory_v2 = optional(object({
        allowed_applications                 = optional(list(string))
        allowed_audiences                    = optional(list(string))
        allowed_groups                       = optional(list(string))
        allowed_identities                   = optional(list(string))
        client_id                            = string
        client_secret_certificate_thumbprint = optional(string)
        client_secret_setting_name           = optional(string)
        jwt_allowed_client_applications      = optional(list(string))
        jwt_allowed_groups                   = optional(list(string))
        login_parameters                     = optional(map(string))
        tenant_auth_endpoint                 = string
        www_authentication_disabled          = optional(bool)
      }))
      apple_v2 = optional(object({
        client_id                  = string
        client_secret_setting_name = string
      }))
      auth_enabled = optional(bool)
      azure_static_web_app_v2 = optional(object({
        client_id = string
      }))
      config_file_path = optional(string)
      custom_oidc_v2 = optional(list(object({
        client_id                     = string
        name                          = string
        name_claim_type               = optional(string)
        openid_configuration_endpoint = string
        scopes                        = optional(list(string))
      })))
      default_provider = optional(string)
      excluded_paths   = optional(list(string))
      facebook_v2 = optional(object({
        app_id                  = string
        app_secret_setting_name = string
        graph_api_version       = optional(string)
        login_scopes            = optional(list(string))
      }))
      forward_proxy_convention                = optional(string)
      forward_proxy_custom_host_header_name   = optional(string)
      forward_proxy_custom_scheme_header_name = optional(string)
      github_v2 = optional(object({
        client_id                  = string
        client_secret_setting_name = string
        login_scopes               = optional(list(string))
      }))
      google_v2 = optional(object({
        allowed_audiences          = optional(list(string))
        client_id                  = string
        client_secret_setting_name = string
        login_scopes               = optional(list(string))
      }))
      http_route_api_prefix = optional(string)
      login = object({
        allowed_external_redirect_urls    = optional(list(string))
        cookie_expiration_convention      = optional(string)
        cookie_expiration_time            = optional(string)
        logout_endpoint                   = optional(string)
        nonce_expiration_time             = optional(string)
        preserve_url_fragments_for_logins = optional(bool)
        token_refresh_extension_time      = optional(number)
        token_store_enabled               = optional(bool)
        token_store_path                  = optional(string)
        token_store_sas_setting_name      = optional(string)
        validate_nonce                    = optional(bool)
      })
      microsoft_v2 = optional(object({
        allowed_audiences          = optional(list(string))
        client_id                  = string
        client_secret_setting_name = string
        login_scopes               = optional(list(string))
      }))
      require_authentication = optional(bool)
      require_https          = optional(bool)
      runtime_version        = optional(string)
      twitter_v2 = optional(object({
        consumer_key                 = string
        consumer_secret_setting_name = string
      }))
      unauthenticated_action = optional(string)
    }))
    backup = optional(object({
      enabled = optional(bool)
      name    = string
      schedule = object({
        frequency_interval       = number
        frequency_unit           = string
        keep_at_least_one_backup = optional(bool)
        retention_period_days    = optional(number)
        start_time               = optional(string)
      })
      storage_account_url = string
    }))
    connection_string = optional(list(object({
      name  = string
      type  = string
      value = string
    })))
    identity = optional(object({
      identity_ids = optional(set(string))
      type         = string
    }))
    logs = optional(object({
      application_logs = optional(object({
        azure_blob_storage = optional(object({
          level             = string
          retention_in_days = number
          sas_url           = string
        }))
        file_system_level = string
      }))
      detailed_error_messages = optional(bool)
      failed_request_tracing  = optional(bool)
      http_logs = optional(object({
        azure_blob_storage = optional(object({
          retention_in_days = optional(number)
          sas_url           = string
        }))
        file_system = optional(object({
          retention_in_days = number
          retention_in_mb   = number
        }))
      }))
    }))
    sticky_settings = optional(object({
      app_setting_names       = optional(list(string))
      connection_string_names = optional(list(string))
    }))
    storage_account = optional(list(object({
      access_key   = string
      account_name = string
      mount_path   = optional(string)
      name         = string
      share_name   = string
      type         = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        can(regex("^[0-9a-zA-Z-]{1,60}$", v.name))
      )
    ])
    error_message = "[from validate.WebAppName: must match ^[0-9a-zA-Z-]{1,60}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        can(regex("^(/[^/]+/[^/]+)+$", v.service_plan_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.allowed_external_redirect_urls == null || (alltrue([for x in v.auth_settings.allowed_external_redirect_urls : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.default_provider == null || (contains(["AzureActiveDirectory", "Facebook", "Github", "Google", "MicrosoftAccount", "Twitter"], v.auth_settings.default_provider)))
      )
    ])
    error_message = "must be one of: \"AzureActiveDirectory\", \"Facebook\", \"Github\", \"Google\", \"MicrosoftAccount\", \"Twitter\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.unauthenticated_client_action == null || (contains(["AllowAnonymous", "RedirectToLoginPage"], v.auth_settings.unauthenticated_client_action)))
      )
    ])
    error_message = "must be one of: \"AllowAnonymous\", \"RedirectToLoginPage\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.active_directory == null || (length(v.auth_settings.active_directory.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.active_directory == null || (v.auth_settings.active_directory.client_secret == null || (length(v.auth_settings.active_directory.client_secret) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.active_directory == null || (v.auth_settings.active_directory.client_secret_setting_name == null || (length(v.auth_settings.active_directory.client_secret_setting_name) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.facebook == null || (length(v.auth_settings.facebook.app_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.facebook == null || (v.auth_settings.facebook.app_secret == null || (length(v.auth_settings.facebook.app_secret) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.facebook == null || (v.auth_settings.facebook.app_secret_setting_name == null || (length(v.auth_settings.facebook.app_secret_setting_name) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.google == null || (length(v.auth_settings.google.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.google == null || (v.auth_settings.google.client_secret == null || (length(v.auth_settings.google.client_secret) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.google == null || (v.auth_settings.google.client_secret_setting_name == null || (length(v.auth_settings.google.client_secret_setting_name) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.microsoft == null || (length(v.auth_settings.microsoft.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.microsoft == null || (v.auth_settings.microsoft.client_secret == null || (length(v.auth_settings.microsoft.client_secret) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings == null || (v.auth_settings.microsoft == null || (v.auth_settings.microsoft.client_secret_setting_name == null || (length(v.auth_settings.microsoft.client_secret_setting_name) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.runtime_version == null || (length(v.auth_settings_v2.runtime_version) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.config_file_path == null || (length(v.auth_settings_v2.config_file_path) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.unauthenticated_action == null || (contains(["AllowAnonymous", "RedirectToLoginPage", "Return401", "Return403"], v.auth_settings_v2.unauthenticated_action)))
      )
    ])
    error_message = "must be one of: \"AllowAnonymous\", \"RedirectToLoginPage\", \"Return401\", \"Return403\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.apple_v2 == null || (length(v.auth_settings_v2.apple_v2.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.apple_v2 == null || (length(v.auth_settings_v2.apple_v2.client_secret_setting_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (length(v.auth_settings_v2.active_directory_v2.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (v.auth_settings_v2.active_directory_v2.client_secret_setting_name == null || (length(v.auth_settings_v2.active_directory_v2.client_secret_setting_name) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (v.auth_settings_v2.active_directory_v2.client_secret_certificate_thumbprint == null || (length(v.auth_settings_v2.active_directory_v2.client_secret_certificate_thumbprint) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (v.auth_settings_v2.active_directory_v2.jwt_allowed_groups == null || (alltrue([for x in v.auth_settings_v2.active_directory_v2.jwt_allowed_groups : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (v.auth_settings_v2.active_directory_v2.jwt_allowed_client_applications == null || (alltrue([for x in v.auth_settings_v2.active_directory_v2.jwt_allowed_client_applications : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (v.auth_settings_v2.active_directory_v2.allowed_groups == null || (alltrue([for x in v.auth_settings_v2.active_directory_v2.allowed_groups : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (v.auth_settings_v2.active_directory_v2.allowed_identities == null || (alltrue([for x in v.auth_settings_v2.active_directory_v2.allowed_identities : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.active_directory_v2 == null || (v.auth_settings_v2.active_directory_v2.allowed_applications == null || (alltrue([for x in v.auth_settings_v2.active_directory_v2.allowed_applications : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.azure_static_web_app_v2 == null || (length(v.auth_settings_v2.azure_static_web_app_v2.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.custom_oidc_v2 == null || alltrue([for item in v.auth_settings_v2.custom_oidc_v2 : (length(item.name) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.custom_oidc_v2 == null || alltrue([for item in v.auth_settings_v2.custom_oidc_v2 : (length(item.client_id) > 0)]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.custom_oidc_v2 == null || alltrue([for item in v.auth_settings_v2.custom_oidc_v2 : (item.name_claim_type == null || (length(item.name_claim_type) > 0))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.custom_oidc_v2 == null || alltrue([for item in v.auth_settings_v2.custom_oidc_v2 : (item.scopes == null || (alltrue([for x in item.scopes : length(x) > 0])))]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.facebook_v2 == null || (length(v.auth_settings_v2.facebook_v2.app_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.facebook_v2 == null || (length(v.auth_settings_v2.facebook_v2.app_secret_setting_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.facebook_v2 == null || (v.auth_settings_v2.facebook_v2.graph_api_version == null || (length(v.auth_settings_v2.facebook_v2.graph_api_version) > 0)))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.google_v2 == null || (length(v.auth_settings_v2.google_v2.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.google_v2 == null || (length(v.auth_settings_v2.google_v2.client_secret_setting_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.google_v2 == null || (v.auth_settings_v2.google_v2.allowed_audiences == null || (alltrue([for x in v.auth_settings_v2.google_v2.allowed_audiences : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.google_v2 == null || (v.auth_settings_v2.google_v2.login_scopes == null || (alltrue([for x in v.auth_settings_v2.google_v2.login_scopes : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.microsoft_v2 == null || (length(v.auth_settings_v2.microsoft_v2.client_id) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.microsoft_v2 == null || (length(v.auth_settings_v2.microsoft_v2.client_secret_setting_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.microsoft_v2 == null || (v.auth_settings_v2.microsoft_v2.allowed_audiences == null || (alltrue([for x in v.auth_settings_v2.microsoft_v2.allowed_audiences : length(x) > 0]))))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.login.token_refresh_extension_time == null || (v.auth_settings_v2.login.token_refresh_extension_time >= 0))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.login.token_store_path == null || (length(v.auth_settings_v2.login.token_store_path) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.login.token_store_sas_setting_name == null || (length(v.auth_settings_v2.login.token_store_sas_setting_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.login.allowed_external_redirect_urls == null || (alltrue([for x in v.auth_settings_v2.login.allowed_external_redirect_urls : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.login.cookie_expiration_convention == null || (contains(["FixedTime", "IdentityProviderDerived"], v.auth_settings_v2.login.cookie_expiration_convention)))
      )
    ])
    error_message = "must be one of: \"FixedTime\", \"IdentityProviderDerived\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.login.cookie_expiration_time == null || (can(regex("^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$", v.auth_settings_v2.login.cookie_expiration_time))))
      )
    ])
    error_message = "[from validate.TimeInterval: must match ^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.login.nonce_expiration_time == null || (can(regex("^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$", v.auth_settings_v2.login.nonce_expiration_time))))
      )
    ])
    error_message = "[from validate.TimeInterval: must match ^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.http_route_api_prefix == null || (length(v.auth_settings_v2.http_route_api_prefix) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.forward_proxy_convention == null || (contains(["Custom", "NoProxy", "Standard"], v.auth_settings_v2.forward_proxy_convention)))
      )
    ])
    error_message = "must be one of: \"Custom\", \"NoProxy\", \"Standard\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.forward_proxy_custom_host_header_name == null || (length(v.auth_settings_v2.forward_proxy_custom_host_header_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.auth_settings_v2 == null || (v.auth_settings_v2.forward_proxy_custom_scheme_header_name == null || (length(v.auth_settings_v2.forward_proxy_custom_scheme_header_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.backup == null || (length(v.backup.name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.backup == null || (v.backup.schedule.frequency_interval >= 0 && v.backup.schedule.frequency_interval <= 1000)
      )
    ])
    error_message = "must be between 0 and 1000"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.backup == null || (contains(["Day", "Hour"], v.backup.schedule.frequency_unit))
      )
    ])
    error_message = "must be one of: \"Day\", \"Hour\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.backup == null || (v.backup.schedule.retention_period_days == null || (v.backup.schedule.retention_period_days >= 0 && v.backup.schedule.retention_period_days <= 9999999))
      )
    ])
    error_message = "must be between 0 and 9999999"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.client_certificate_mode == null || (contains(["Optional", "OptionalInteractiveUser", "Required"], v.client_certificate_mode))
      )
    ])
    error_message = "must be one of: \"Optional\", \"OptionalInteractiveUser\", \"Required\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.connection_string == null || alltrue([for item in v.connection_string : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.connection_string == null || alltrue([for item in v.connection_string : (contains(["ApiHub", "Custom", "DocDb", "EventHub", "MySql", "NotificationHub", "PostgreSQL", "RedisCache", "SQLAzure", "SQLServer", "ServiceBus"], item.type))])
      )
    ])
    error_message = "must be one of: \"ApiHub\", \"Custom\", \"DocDb\", \"EventHub\", \"MySql\", \"NotificationHub\", \"PostgreSQL\", \"RedisCache\", \"SQLAzure\", \"SQLServer\", \"ServiceBus\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.virtual_network_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.virtual_network_subnet_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.identity == null || (contains(["UserAssigned", "SystemAssigned", "SystemAssigned, UserAssigned"], v.identity.type))
      )
    ])
    error_message = "must be one of: \"UserAssigned\", \"SystemAssigned\", \"SystemAssigned, UserAssigned\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.identity == null || (v.identity.identity_ids == null || (alltrue([for x in v.identity.identity_ids : can(regex("^(/[^/]+/[^/]+)+$", x))])))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.key_vault_reference_identity_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.key_vault_reference_identity_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.logs == null || (v.logs.application_logs == null || (contains(["Error", "Information", "Off", "Verbose", "Warning"], v.logs.application_logs.file_system_level)))
      )
    ])
    error_message = "must be one of: \"Error\", \"Information\", \"Off\", \"Verbose\", \"Warning\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.logs == null || (v.logs.application_logs == null || (v.logs.application_logs.azure_blob_storage == null || (contains(["Error", "Information", "Verbose", "Warning"], v.logs.application_logs.azure_blob_storage.level))))
      )
    ])
    error_message = "must be one of: \"Error\", \"Information\", \"Verbose\", \"Warning\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.logs == null || (v.logs.http_logs == null || (v.logs.http_logs.file_system == null || (v.logs.http_logs.file_system.retention_in_mb >= 25 && v.logs.http_logs.file_system.retention_in_mb <= 100)))
      )
    ])
    error_message = "must be between 25 and 100"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.logs == null || (v.logs.http_logs == null || (v.logs.http_logs.file_system == null || (v.logs.http_logs.file_system.retention_in_days >= 0)))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.logs == null || (v.logs.http_logs == null || (v.logs.http_logs.azure_blob_storage == null || (v.logs.http_logs.azure_blob_storage.retention_in_days == null || (v.logs.http_logs.azure_blob_storage.retention_in_days >= 0))))
      )
    ])
    error_message = "must be at least 0"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.dotnet_version == null || (contains(["3.1", "5.0", "6.0", "7.0", "8.0", "9.0", "10.0"], v.site_config.application_stack.dotnet_version)))
      )
    ])
    error_message = "must be one of: \"3.1\", \"5.0\", \"6.0\", \"7.0\", \"8.0\", \"9.0\", \"10.0\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.go_version == null || (contains(["1.19", "1.18"], v.site_config.application_stack.go_version)))
      )
    ])
    error_message = "must be one of: \"1.19\", \"1.18\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.php_version == null || (contains(["7.4", "8.0", "8.1", "8.2", "8.3", "8.4", "8.5"], v.site_config.application_stack.php_version)))
      )
    ])
    error_message = "must be one of: \"7.4\", \"8.0\", \"8.1\", \"8.2\", \"8.3\", \"8.4\", \"8.5\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.python_version == null || (contains(["3.7", "3.8", "3.9", "3.10", "3.11", "3.12", "3.13", "3.14"], v.site_config.application_stack.python_version)))
      )
    ])
    error_message = "must be one of: \"3.7\", \"3.8\", \"3.9\", \"3.10\", \"3.11\", \"3.12\", \"3.13\", \"3.14\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.node_version == null || (contains(["12-lts", "14-lts", "16-lts", "18-lts", "20-lts", "22-lts", "24-lts"], v.site_config.application_stack.node_version)))
      )
    ])
    error_message = "must be one of: \"12-lts\", \"14-lts\", \"16-lts\", \"18-lts\", \"20-lts\", \"22-lts\", \"24-lts\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.java_version == null || (contains(["8", "11", "17", "21", "25"], v.site_config.application_stack.java_version)))
      )
    ])
    error_message = "must be one of: \"8\", \"11\", \"17\", \"21\", \"25\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.java_server == null || (contains(["JAVA", "TOMCAT", "JBOSSEAP"], v.site_config.application_stack.java_server)))
      )
    ])
    error_message = "must be one of: \"JAVA\", \"TOMCAT\", \"JBOSSEAP\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.docker_image_name == null || (length(v.site_config.application_stack.docker_image_name) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.application_stack == null || (v.site_config.application_stack.docker_registry_username == null || (length(v.site_config.application_stack.docker_registry_username) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.requests == null || (v.site_config.auto_heal_setting.trigger.requests.count >= 1)))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.status_code == null || alltrue([for item in v.site_config.auto_heal_setting.trigger.status_code : (item.count >= 1)])))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.status_code == null || alltrue([for item in v.site_config.auto_heal_setting.trigger.status_code : (item.path == null || (length(item.path) > 0))])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.slow_request == null || (can(regex("^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$", v.site_config.auto_heal_setting.trigger.slow_request.time_taken)))))
      )
    ])
    error_message = "[from appServiceValidate.TimeInterval: must match ^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.slow_request == null || (can(regex("^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$", v.site_config.auto_heal_setting.trigger.slow_request.interval)))))
      )
    ])
    error_message = "[from appServiceValidate.TimeInterval: must match ^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.slow_request == null || (v.site_config.auto_heal_setting.trigger.slow_request.count >= 1)))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.slow_request_with_path == null || alltrue([for item in v.site_config.auto_heal_setting.trigger.slow_request_with_path : (can(regex("^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$", item.time_taken)))])))
      )
    ])
    error_message = "[from appServiceValidate.TimeInterval: must match ^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.slow_request_with_path == null || alltrue([for item in v.site_config.auto_heal_setting.trigger.slow_request_with_path : (can(regex("^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$", item.interval)))])))
      )
    ])
    error_message = "[from appServiceValidate.TimeInterval: must match ^([0-9][0-9]):([0-5][0-9]):([0-5][0-9])$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.slow_request_with_path == null || alltrue([for item in v.site_config.auto_heal_setting.trigger.slow_request_with_path : (item.count >= 1)])))
      )
    ])
    error_message = "must be at least 1"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.trigger == null || (v.site_config.auto_heal_setting.trigger.slow_request_with_path == null || alltrue([for item in v.site_config.auto_heal_setting.trigger.slow_request_with_path : (item.path == null || (length(item.path) > 0))])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.auto_heal_setting == null || (v.site_config.auto_heal_setting.action == null || (contains(["Recycle"], v.site_config.auto_heal_setting.action.action_type)))
      )
    ])
    error_message = "must be one of: \"Recycle\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.container_registry_managed_identity_client_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.site_config.container_registry_managed_identity_client_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.service_tag == null || (length(item.service_tag) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.virtual_network_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.virtual_network_subnet_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.name == null || (length(item.name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.priority == null || (item.priority >= 1 && item.priority <= 2147483647))])
      )
    ])
    error_message = "must be between 1 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.action == null || (contains(["Allow", "Deny"], item.action)))])
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_azure_fdid == null || (alltrue([for x in item.x_azure_fdid : can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", x))])))]))])
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_fd_health_probe == null || (alltrue([for x in item.x_fd_health_probe : contains(["1"], x)])))]))])
      )
    ])
    error_message = "must be one of: \"1\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction == null || alltrue([for item in v.site_config.ip_restriction : (item.description == null || (length(item.description) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ip_restriction_default_action == null || (contains(["Allow", "Deny"], v.site_config.ip_restriction_default_action))
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.service_tag == null || (length(item.service_tag) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.virtual_network_subnet_id == null || (can(regex("^(/[^/]+/[^/]+)+$", item.virtual_network_subnet_id))))])
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.name == null || (length(item.name) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.priority == null || (item.priority >= 1 && item.priority <= 2147483647))])
      )
    ])
    error_message = "must be between 1 and 2147483647"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.action == null || (contains(["Allow", "Deny"], item.action)))])
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_azure_fdid == null || (alltrue([for x in item.x_azure_fdid : can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", x))])))]))])
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.headers == null || alltrue([for item in item.headers : (item.x_fd_health_probe == null || (alltrue([for x in item.x_fd_health_probe : contains(["1"], x)])))]))])
      )
    ])
    error_message = "must be one of: \"1\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction == null || alltrue([for item in v.site_config.scm_ip_restriction : (item.description == null || (length(item.description) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_ip_restriction_default_action == null || (contains(["Allow", "Deny"], v.site_config.scm_ip_restriction_default_action))
      )
    ])
    error_message = "must be one of: \"Allow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.load_balancing_mode == null || (contains(["LeastRequests", "WeightedRoundRobin", "LeastResponseTime", "WeightedTotalTraffic", "RequestHash", "PerSiteRoundRobin"], v.site_config.load_balancing_mode))
      )
    ])
    error_message = "must be one of: \"LeastRequests\", \"WeightedRoundRobin\", \"LeastResponseTime\", \"WeightedTotalTraffic\", \"RequestHash\", \"PerSiteRoundRobin\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.managed_pipeline_mode == null || (contains(["Classic", "Integrated"], v.site_config.managed_pipeline_mode))
      )
    ])
    error_message = "must be one of: \"Classic\", \"Integrated\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.remote_debugging_version == null || (contains(["VS2022"], v.site_config.remote_debugging_version))
      )
    ])
    error_message = "must be one of: \"VS2022\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.ftps_state == null || (contains(["AllAllowed", "Disabled", "FtpsOnly"], v.site_config.ftps_state))
      )
    ])
    error_message = "must be one of: \"AllAllowed\", \"Disabled\", \"FtpsOnly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.health_check_eviction_time_in_min == null || (v.site_config.health_check_eviction_time_in_min >= 2 && v.site_config.health_check_eviction_time_in_min <= 10)
      )
    ])
    error_message = "must be between 2 and 10"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.worker_count == null || (v.site_config.worker_count >= 1 && v.site_config.worker_count <= 100)
      )
    ])
    error_message = "must be between 1 and 100"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.minimum_tls_version == null || (contains(["1.1", "1.3", "1.2", "1.0"], v.site_config.minimum_tls_version))
      )
    ])
    error_message = "must be one of: \"1.1\", \"1.3\", \"1.2\", \"1.0\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.scm_minimum_tls_version == null || (contains(["1.1", "1.3", "1.2", "1.0"], v.site_config.scm_minimum_tls_version))
      )
    ])
    error_message = "must be one of: \"1.1\", \"1.3\", \"1.2\", \"1.0\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.site_config.minimum_tls_cipher_suite == null || (contains(["TLS_AES_128_GCM_SHA256", "TLS_AES_256_GCM_SHA384", "TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256", "TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256", "TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384", "TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA", "TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256", "TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256", "TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA", "TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384", "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384", "TLS_RSA_WITH_AES_128_CBC_SHA", "TLS_RSA_WITH_AES_128_CBC_SHA256", "TLS_RSA_WITH_AES_128_GCM_SHA256", "TLS_RSA_WITH_AES_256_CBC_SHA", "TLS_RSA_WITH_AES_256_CBC_SHA256", "TLS_RSA_WITH_AES_256_GCM_SHA384"], v.site_config.minimum_tls_cipher_suite))
      )
    ])
    error_message = "must be one of: \"TLS_AES_128_GCM_SHA256\", \"TLS_AES_256_GCM_SHA384\", \"TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256\", \"TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256\", \"TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384\", \"TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA\", \"TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256\", \"TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256\", \"TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA\", \"TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384\", \"TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384\", \"TLS_RSA_WITH_AES_128_CBC_SHA\", \"TLS_RSA_WITH_AES_128_CBC_SHA256\", \"TLS_RSA_WITH_AES_128_GCM_SHA256\", \"TLS_RSA_WITH_AES_256_CBC_SHA\", \"TLS_RSA_WITH_AES_256_CBC_SHA256\", \"TLS_RSA_WITH_AES_256_GCM_SHA384\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.sticky_settings == null || (v.sticky_settings.app_setting_names == null || (alltrue([for x in v.sticky_settings.app_setting_names : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.sticky_settings == null || (v.sticky_settings.connection_string_names == null || (alltrue([for x in v.sticky_settings.connection_string_names : length(x) > 0])))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.storage_account == null || alltrue([for item in v.storage_account : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.storage_account == null || alltrue([for item in v.storage_account : (contains(["AzureBlob", "AzureFiles"], item.type))])
      )
    ])
    error_message = "must be one of: \"AzureBlob\", \"AzureFiles\""
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.storage_account == null || alltrue([for item in v.storage_account : (length(item.account_name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.storage_account == null || alltrue([for item in v.storage_account : (length(item.share_name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.storage_account == null || alltrue([for item in v.storage_account : (length(item.access_key) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.zip_deploy_file == null || (length(v.zip_deploy_file) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.linux_web_apps : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 27 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

