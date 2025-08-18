variable "region" {
  type = string
}

variable "install_id" {
  type = string
}

variable "upstream_registry_url" {
  type    = string
  default = "ghcr.io"
}

variable "credential_arn" {
  type = string
}
