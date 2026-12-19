resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_log_analytics_workspace" "law" {
  name = "${var.project_name}-law"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  sku = "PerGB2018"
  retention_in_days = 30
}
resource "azurerm_kubernetes_cluster" "aks" {
  name = "${var.project_name}-aks"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix = var.project_name
  default_node_pool { name = "system"
  node_count = var.node_count
  vm_size = var.vm_size
  type = "VirtualMachineScaleSets" }
  identity { type = "SystemAssigned" }
  network_profile { network_plugin = "azure"
  network_plugin_mode = "overlay"
  load_balancer_sku = "standard" }
  oms_agent { log_analytics_workspace_id = azurerm_log_analytics_workspace.law.id }
  tags = { environment = "lab"
  managed_by = "terraform" }
}
