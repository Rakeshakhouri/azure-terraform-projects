resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_log_analytics_workspace" "law" {
  name = "${var.project_name}-law"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  sku = "PerGB2018"
  retention_in_days = 30
}
resource "azurerm_monitor_action_group" "ag" {
  name = "${var.project_name}-ag"
  resource_group_name = azurerm_resource_group.rg.name
  short_name = "monalert"
  email_receiver { name = "ops-email"
  email_address = var.alert_email }
}
# Add an alert rule after attaching a supported monitored resource. This workspace/action group are reusable foundations.

