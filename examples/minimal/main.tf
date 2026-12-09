terraform {
  required_version = ">= 1.12.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = ">= 0.125.2"
    }
    netbox = {
      source  = "netboxlabs/netbox"
      version = ">= 0.1.0"
    }
  }
}

# server_url and api_token can also come from NETBOX_SERVER_URL and NETBOX_API_TOKEN.
provider "netbox" {
  server_url = "https://demo.netbox.dev"
  api_token  = var.netbox_api_token
}

provider "proxmox" {
  endpoint = "https://10.0.0.2:8006/"
  username = "username@realm"
  password = var.proxmox_password
  ssh {
    agent = true
  }
}

variable "netbox_api_token" {
  type      = string
  sensitive = true
}

variable "proxmox_password" {
  type      = string
  sensitive = true
}

module "vm" {
  source = "../.."

  vm_hostname   = "test"
  vm_username   = "username"
  ssh_keys      = ["ssh-ed25519 <SSH_KEY>"]
  netbox_tenant = "<tenant name>"
  ip_range_id   = 1
}
