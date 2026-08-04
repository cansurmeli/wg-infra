# README

Infrastructure as Code for deploying and managing a hardened WireGuard VPN server on DigitalOcean using Terraform and Ansible.

## Features

* Ubuntu 24.04 LTS
* DigitalOcean Droplet provisioning
* Native WireGuard (no Docker)
* Terraform for infrastructure provisioning
* Ansible for system configuration
* Declarative peer management
* SSH key authentication only
* Custom SSH port
* UFW + DigitalOcean Firewall
* Fail2Ban
* Automatic security updates
* Reproducible deployments

## Repository Structure

```text
.
├── terraform/
├── ansible/
├── generated/
├── scripts/
├── Makefile
└── README.md
```

## Prerequisites

* Terraform
* Ansible
* DigitalOcean account
* DigitalOcean API token
* SSH key uploaded to DigitalOcean

## Quick Start

```bash
git clone git@github.com:<your-user>/wireguard-infra.git
cd wireguard-infra
cp terraform/terraform.tfvars.example terraform/terraform.tfvars
cp ansible/group_vars/all.yml.example ansible/group_vars/all.yml
```

Edit both configuration files to match your environment.

Deploy:

```bash
make init
make plan
make deploy
```

## Management

Generate a client configuration:

```bash
make qr PEER=iphone
```

Check VPN status:

```bash
make status
```

Destroy infrastructure:

```bash
make destroy
```

## Security

* WireGuard runs natively on the host.
* Only SSH and WireGuard are exposed.
* SSH uses public key authentication only.
* Root login is disabled.
* Firewalling is enforced by both DigitalOcean Firewall and UFW.
* WireGuard private keys are never committed to Git.

## License

MIT

