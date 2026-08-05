data "digitalocean_ssh_key" "admin" {
  name = var.ssh_key_name
}

locals {
  common_tags = distinct(concat(
    [
      var.project_name,
      "wireguard",
      "terraform",
    ],
    var.tags,
  ))
}

resource "digitalocean_droplet" "wireguard" {
  name   = "${var.project_name}-wireguard"
  region = var.region
  size   = var.droplet_size
  image  = var.droplet_image

  ipv6       = var.enable_ipv6
  monitoring = false

  ssh_keys = [
    data.digitalocean_ssh_key.admin.fingerprint,
  ]

  user_data = templatefile(
    "$[path.module]/cloud-init.yaml.tftpl",
    {
      admin_user = var.admin_user
      ssh_port   = var.ssh_port
      ssh_public_key = trimspace(
        data.digitalocean_ssh_key.admin.public_key
      )
    }
  )

  tags = local.common_tags

  lifecycle {
    precondition {
      condition     = var.ssh_port != var.wireguard_port
      error_message = "ssh_port and wireguard_port must not be the same."
    }
  }
}

resource "digitalocean_reserved_ip" "wireguard" {
  region = var.region
}

resource "digitalocean_reserved_ip_assignment" "wireguard" {
  ip_address = digitalocean_reserved_ip.wireguard.ip_address
  droplet_id = digitalocean_droplet.wireguard.id
}
