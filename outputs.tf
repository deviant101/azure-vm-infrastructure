output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "vnet_name" {
  description = "Name of the virtual network"
  value       = azurerm_virtual_network.main.name
}

output "vnet_id" {
  description = "ID of the virtual network"
  value       = azurerm_virtual_network.main.id
}

output "subnet_id" {
  description = "ID of the subnet"
  value       = azurerm_subnet.main.id
}

output "vm1_private_ip" {
  description = "Private IP address of VM1"
  value       = module.vm1.private_ip_address
}

output "vm1_public_ip" {
  description = "Public IP address of VM1"
  value       = module.vm1.public_ip_address
}

output "vm2_private_ip" {
  description = "Private IP address of VM2"
  value       = module.vm2.private_ip_address
}

output "vm2_public_ip" {
  description = "Public IP address of VM2"
  value       = module.vm2.public_ip_address
}

output "vm3_private_ip" {
  description = "Private IP address of VM3"
  value       = module.vm3.private_ip_address
}

output "vm3_public_ip" {
  description = "Public IP address of VM3"
  value       = module.vm3.public_ip_address
}
