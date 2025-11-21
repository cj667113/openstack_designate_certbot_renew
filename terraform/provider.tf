terraform {
  required_version = ">= 1.1.0"

  required_providers {
    openstack = {
      source  = "terraform-provider-openstack/openstack"
      version = ">= 1.54.0"
    }
  }
}

provider "openstack" {
  # If unset, the provider will read OS_* env vars (recommended).
  # Uncomment & plug variables in if you prefer explicit config:
  #
  # auth_url    = var.os_auth_url
  # region      = var.os_region
  # user_name   = var.os_username
  # password    = var.os_password
  # tenant_name = var.os_project_name
  # domain_name = var.os_user_domain_name
}
