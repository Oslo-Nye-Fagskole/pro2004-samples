output "resource_id" {
  value = azurerm_linux_web_app.shop.id
}

output "name" {
  value = azurerm_linux_web_app.shop.name
}

output "url" {
  value = "https://${azurerm_linux_web_app.shop.default_hostname}"
}

output "service_plan_id" {
  value = azurerm_service_plan.shop.id
}
