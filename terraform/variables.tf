variable "do_token" {
  description = "DigitalOcean API token"
  type        = string
  sensitive   = true
}

variable "project_name" {
  description = "Name used for DigitalOcean resources."
  type        = string
  default     = "wireguard"
}

variable "region" {
  description = "DigitalOcean region in which to create the droplet."
  type        = string
  default     = "fra1"
}

variable "droplet_size" {
  description = "DigitalOcean Droplet size slug."
  type        = string
  default     = "s-1vcpu-512mb-10gb"
}

variable "droplet_image" {
  description = "Operating system image slug."
  type        = string
  default     = "ubuntu-22-04-x64"
}

variable "ssh_key_name" {
  description = "Name of an existing SSH key in the DigitalOcean account."
  type        = string
}

variable "admin_user" {
  description = "Non-root administrative user created by cloud-init."
  type        = string
  default     = "can"

  validation {
    condition     = can(regex("^[a-z_][a-z0-9_-]*$", var.admin_user))
    error_message = "admin_user must be a valid lowercase Linux username."
  }
}

variable "ssh_port" {
  description = "Custom SSH listening port."
  type        = number
  default     = 51822

  validation {
    condition     = var.ssh_port >= 1024 && var.ssh_port <= 65535
    error_message = "ssh_port must be between 1024 and 65535."
  }
}

variable "wireguard_port" {
  description = "Public WireGuard UDP port."
  type        = number
  default     = 51820

  validation {
    condition     = var.wireguard_port >= 1024 && var.wireguard_port <= 65535
    error_message = "wireguard_port must be between 1024 and 65535."
  }
}

variable "ssh_allowed_ipv4" {
  description = <<-EOT
        IPv4 CIDR ranges allowed to connect through SSH.

        Mobile addresses normally change, so 0.0.0.0/0 may be necessary for 
        iPhone access. SSH remains protected by public-key authentication.
    EOT

  type    = list(string)
  default = ["0.0.0.0/0"]

  validation {
    condition = alltrue([
      for cidr in var.ssh_allowed_ipv4 : can(cidrhost(cidr, 0))
    ])
    error_message = "Every ssh_allowed_ipv4 entry must be a valid CIDR range."
  }
}

variable "enable_ipv6" {
  description = "Whether to enable IPv6 on the droplet."
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional tags attached to the Droplet."
  type        = list(string)
  default     = ["wireguard", "wg"]
}


