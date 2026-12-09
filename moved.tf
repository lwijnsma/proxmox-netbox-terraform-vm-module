moved {
  from = netbox_interface.myvm-eno1
  to   = netbox_virtual_machine_interface.eno1
}

moved {
  from = netbox_virtual_machine.myvm
  to   = netbox_virtual_machine.vm
}

moved {
  from = proxmox_virtual_environment_vm.myvm
  to   = proxmox_virtual_environment_vm.vm
}

moved {
  from = netbox_available_ip_address.vm_ip
  to   = netbox_ip_address.vm_ip
}

moved {
  from = netbox_primary_ip.myvm_primary_ip
  to   = netbox_virtual_machine_primary_ip4.vm_primary_ip
}
