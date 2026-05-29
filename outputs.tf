output "vm_id" {
  description = "The unique ID of the created Virtual Machine"
  value       = harvester_virtualmachine.vm.id
}

output "vm_name" {
  description = "The name of the created Virtual Machine"
  value       = harvester_virtualmachine.vm.name
}

output "vm_ip_address" {
  description = "The IP address of the Virtual Machine (once DHCP lease is acquired)"
  value       = harvester_virtualmachine.vm.network_interface[0].ip_address
}

output "vlan_network_id" {
  description = "The ID of the created VLAN network"
  value       = harvester_network.vlan.id
}
