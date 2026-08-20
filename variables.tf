variable "cf_api_url" {
  description = "Cloud Foundry API URL."
  type        = string
  default     = null
  nullable    = true
}

variable "cf_user" {
  description = "Cloud Foundry username."
  type        = string
  default     = null
  nullable    = true
}

variable "cf_password" {
  description = "Cloud Foundry password."
  type        = string
  default     = null
  nullable    = true
  sensitive   = true
}

variable "cf_client_id" {
  description = "Cloud Foundry OAuth client ID."
  type        = string
  default     = null
  nullable    = true
}

variable "cf_client_secret" {
  description = "Cloud Foundry OAuth client secret."
  type        = string
  default     = null
  nullable    = true
  sensitive   = true
}

variable "cf_access_token" {
  description = "Cloud Foundry OAuth access token."
  type        = string
  default     = null
  nullable    = true
  sensitive   = true
}

variable "cf_refresh_token" {
  description = "Cloud Foundry OAuth refresh token, used with cf_access_token."
  type        = string
  default     = null
  nullable    = true
  sensitive   = true
}

variable "cf_origin" {
  description = "Cloud Foundry identity provider origin."
  type        = string
  default     = null
  nullable    = true
}

variable "cf_skip_ssl_validation" {
  description = "Skip SSL certificate validation when connecting to Cloud Foundry."
  type        = bool
  default     = false
}
