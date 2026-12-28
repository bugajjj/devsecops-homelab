output "management_vm_id" {
  description = "Management virtual machine ID"
  value       = proxmox_virtual_environment_vm.management.vm_id
}

output "management_vm_name" {
  description = "Management virtual machine name"
  value       = proxmox_virtual_environment_vm.management.name
}
