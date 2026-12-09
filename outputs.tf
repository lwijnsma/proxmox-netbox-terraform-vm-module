output "instance_ip_addr" {
  description = "IP address (with prefix length) assigned to the VM in NetBox."
  value       = netbox_ip_address.vm_ip.address
}