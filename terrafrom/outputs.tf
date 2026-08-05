output "droplet_id" {
  description = "DigitalOcean Droplet ID."
  value       = digitalocean_droplet.wireguard.id
}

output "droplet_name" {
  description = "DigitalOcean Droplet name."
  value       = digitalocean_droplet.wireguard.name
}

output "reserved_ipv4" {
  description = "Stable public IPv4 address assigned to the VPN server."
  value       = digitalocean_reserved_ip.wireguard.ip_address
}

output "ssh_user" {
  description = "Administrative SSH username."
  value       = var.admin_user
}

output "ssh_port" {
  description = "Administrative SSH port."
  value       = var.ssh_port
}

output "ssh_command" {
  description = "Command for connecting to the Droplet."
  value = format(
    "ssh -p %d %s@%s",
    var.ssh_port,
    var.admin_user,
    digitalocean_reserved_ip.wireguard.ip_address,
  )
}

output "ansible_host" {
  description = "Host address to use in the Ansible inventory."
  value       = digitalocean_reserved_ip.wireguard.ip_address
}

output "wireguard_endpoint" {
  description = "Public WireGuard endpoint."
  value = format(
    "%s:%d",
    digitalocean_reserved_ip.wireguard.ip_address,
    var.wireguard_port,
  )
}
