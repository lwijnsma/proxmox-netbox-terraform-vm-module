variable "pve_node" {
  description = "Proxmox node to create the VM on."
  type        = string
  default     = "pve"
}
variable "qemu_agent" {
  description = "Enable the QEMU guest agent."
  type        = bool
  default     = true
}
variable "vm_hostname" {
  description = "Hostname of the VM; also used as the NetBox name and DNS name."
  type        = string
}
variable "vm_username" {
  description = "Username for the cloud-init user account."
  type        = string
}
variable "vm_tags" {
  description = "Tags applied to the Proxmox VM."
  type        = list(string)
  default     = ["terraform"]
}
variable "vm_bridge" {
  description = "Proxmox bridge the VM's network device attaches to."
  type        = string
  default     = "vmbr0"
}
variable "vm_datastore" {
  description = "Proxmox datastore for the VM disk."
  type        = string
  default     = "local-lvm"
}
variable "vm_disk_size" {
  description = "Size of the VM disk in GB."
  type        = number
  default     = 20
}
variable "vm_memory" {
  description = "Memory of the VM in MB."
  type        = number
  default     = 2048
}
variable "vm_cpus" {
  description = "Number of vCPUs for the VM."
  type        = number
  default     = 2
}
variable "vm_vlan_id" {
  description = "VLAN ID of the VM's network device."
  type        = number
  default     = 1610
}
variable "vm_description" {
  description = "Description of the Proxmox VM."
  type        = string
  default     = "Managed by Terraform"
}
variable "netbox_cluster" {
  description = "Name of the NetBox cluster the VM is added to."
  type        = string
  default     = "Proxmox"
}
variable "netbox_tenant" {
  description = "Name of the NetBox tenant that owns the VM."
  type        = string
}
variable "netbox_device_role" {
  description = "Name of the NetBox device role assigned to the VM."
  type        = string
  default     = "Application Server"
}
variable "ssh_keys" {
  description = "SSH public keys for the cloud-init user account."
  type        = list(string)
  default     = null
}
variable "cloud_image_name" {
  description = "File name of the cloud image in the Proxmox 'local' import datastore."
  type        = string
  default     = "debian-13-generic-amd64.qcow2"
}
variable "ip_range_id" {
  description = "ID of the netbox_ip_range to allocate the VM's IP address from."
  type        = number
}
