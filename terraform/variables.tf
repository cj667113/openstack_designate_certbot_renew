variable "challenge" {
  description = "ACME DNS-01 challenge value passed by certbot"
  type        = string
}

variable "zone_id" {
  description = "OpenStack Designate Zone ID where the TXT record will be created"
  type        = string
}

variable "base_domain" {
  description = "Base domain name (e.g. example.com or test.example.com)"
  type        = string
}

variable "record_name" {
  description = "Left-hand side of the ACME challenge record (usually _acme-challenge)"
  type        = string
  default     = "_acme-challenge"
}

variable "record_ttl" {
  description = "TTL for the ACME TXT record"
  type        = number
  default     = 10
}

# Optional: if you want to configure the OpenStack provider via variables instead of OS_* env vars
variable "os_auth_url" {
  description = "OpenStack Identity (Keystone) auth URL"
  type        = string
  default     = ""
}

variable "os_region" {
  description = "OpenStack region name"
  type        = string
  default     = ""
}

variable "os_user_domain_name" {
  description = "OpenStack user domain name"
  type        = string
  default     = ""
}

variable "os_project_name" {
  description = "OpenStack project/tenant name"
  type        = string
  default     = ""
}

variable "os_username" {
  description = "OpenStack username"
  type        = string
  default     = ""
}

variable "os_password" {
  description = "OpenStack password"
  type        = string
  default     = ""
}
