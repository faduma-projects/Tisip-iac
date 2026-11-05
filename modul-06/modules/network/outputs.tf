output "subnet_id" {
  value       = azurerm_subnet.main.id
  description = "ID til subnettet som nettverksmodulen oppretter."
}