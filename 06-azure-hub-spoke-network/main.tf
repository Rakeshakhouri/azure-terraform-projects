resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_virtual_network" "hub" {
  name = "${var.project_name}-hub-vnet"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space = ["10.60.0.0/16"]
}
resource "azurerm_subnet" "firewall" {
  name = "AzureFirewallSubnet"
  resource_group_name = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hub.name
  address_prefixes = ["10.60.0.0/24"]
}
resource "azurerm_virtual_network" "spoke" {
  name = "${var.project_name}-spoke-vnet"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space = ["10.61.0.0/16"]
}
resource "azurerm_subnet" "workload" {
  name = "workload-subnet"
  resource_group_name = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.spoke.name
  address_prefixes = ["10.61.1.0/24"]
}
resource "azurerm_virtual_network_peering" "hub_to_spoke" {
  name = "hub-to-spoke"
  resource_group_name = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.hub.name
  remote_virtual_network_id = azurerm_virtual_network.spoke.id
  allow_virtual_network_access = true
  allow_forwarded_traffic = true
}
resource "azurerm_virtual_network_peering" "spoke_to_hub" {
  name = "spoke-to-hub"
  resource_group_name = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.spoke.name
  remote_virtual_network_id = azurerm_virtual_network.hub.id
  allow_virtual_network_access = true
  allow_forwarded_traffic = true
}
