output "hub_vnet_id" { value = azurerm_virtual_network.hub.id }
output "spoke_vnet_id" { value = azurerm_virtual_network.spoke.id }
output "peering_state_hub_to_spoke" { value = azurerm_virtual_network_peering.hub_to_spoke.id }
