output "resource_group_name" { value = azurerm_resource_group.rg.name }
output "log_analytics_workspace_id" { value = azurerm_log_analytics_workspace.law.id }
output "policy_assignment_id" { value = azurerm_subscription_policy_assignment.secure_transfer.id }
