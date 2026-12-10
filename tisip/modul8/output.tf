output "resource_group_name" {
  description = "Navnet på ressursgruppen som ble opprettet"
  value       = var.rg_name
}

output "name_prefix" {
  description = "Navneprefikset alle ressursene dine deler"
  value       = var.name_prefix
}

output "subnet_id" {
  value = module.name.subnet_id
}