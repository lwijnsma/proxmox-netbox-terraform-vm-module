data "netbox_cluster" "vm_cluster" {
  name = var.netbox_cluster
}

data "netbox_tenant" "tenant" {
  name = var.netbox_tenant
}

data "netbox_device_role" "role" {
  name = var.netbox_device_role
}

resource "netbox_virtual_machine" "vm" {
  cluster_id = data.netbox_cluster.vm_cluster.id
  name       = var.vm_hostname
  memory     = var.vm_memory
  vcpus      = var.vm_cpus
  role_id    = data.netbox_device_role.role.id
  tenant_id  = data.netbox_tenant.tenant.id
}

resource "netbox_virtual_disk" "scsi0" {
  name               = "scsi0"
  description        = "Main disk"
  size               = var.vm_disk_size * 1024
  virtual_machine_id = netbox_virtual_machine.vm.id
}

resource "netbox_virtual_machine_interface" "eno1" {
  name               = "eno1"
  virtual_machine_id = netbox_virtual_machine.vm.id
}

resource "netbox_ip_address" "vm_ip" {
  allocate_from = {
    ip_range = var.ip_range_id
  }
  status               = "active"
  dns_name             = var.vm_hostname
  assigned_object_type = "virtualization.vminterface"
  assigned_object_id   = netbox_virtual_machine_interface.eno1.id
}

resource "netbox_virtual_machine_primary_ip4" "vm_primary_ip" {
  primary_ip4_id     = netbox_ip_address.vm_ip.id
  virtual_machine_id = netbox_virtual_machine.vm.id
}
