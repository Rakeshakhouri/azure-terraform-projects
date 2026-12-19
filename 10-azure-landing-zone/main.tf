resource "azurerm_resource_group" "rg" { name = "${var.project_name}-platform-rg"
  location = var.location }
resource "azurerm_log_analytics_workspace" "law" {
  name = "${var.project_name}-law"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  sku = "PerGB2018"
  retention_in_days = 30
}
resource "azurerm_subscription_policy_assignment" "secure_transfer" {
  name                 = "require-secure-transfer"
  subscription_id      = "/subscriptions/${var.subscription_id}"
  policy_definition_id = "/providers/Microsoft.Authorization/policyDefinitions/8e3af657-a8ff-443c-a75c-2fe8c4bcb635"
  display_name         = "Audit secure transfer requirement for storage accounts"
  description          = "Starter governance assignment. Review effect and exemptions before production use."
}
