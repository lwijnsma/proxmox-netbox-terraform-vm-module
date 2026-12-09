data "proxmox_file" "cloud_image" {
  node_name    = var.pve_node
  datastore_id = "local"
  content_type = "import"
  file_name    = var.cloud_image_name
}

resource "proxmox_virtual_environment_vm" "vm" {
  name        = var.vm_hostname
  description = var.vm_description
  tags        = var.vm_tags
  node_name   = var.pve_node

  cpu {
    cores = var.vm_cpus
  }

  memory {
    dedicated = var.vm_memory
  }

  agent {
    enabled = var.qemu_agent
  }

  disk {
    datastore_id = var.vm_datastore
    file_id      = data.proxmox_file.cloud_image.id
    interface    = "virtio0"
    iothread     = true
    size         = var.vm_disk_size
  }

  initialization {
    user_account {
      keys     = var.ssh_keys
      username = var.vm_username
    }
    ip_config {
      ipv4 {
        address = netbox_ip_address.vm_ip.address
        gateway = cidrhost(netbox_ip_address.vm_ip.address, 1)
      }
    }
  }

  network_device {
    bridge  = var.vm_bridge
    vlan_id = var.vm_vlan_id
  }

  operating_system {
    type = "l26"
  }

  vga {
    type = "serial0"
  }

  serial_device {}
}
