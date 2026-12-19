data "azurerm_client_config" "current" {}
resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_key_vault" "kv" {
  name = "${var.project_name}-${substr(sha256(var.project_name), 0, 8)}"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  tenant_id = var.tenant_id
  sku_name = "standard"
  enable_rbac_authorization = true
  soft_delete_retention_days = 7
  purge_protection_enabled = true
  public_network_access_enabled = true
}
resource "azurerm_role_assignment" "admin" {
  scope = azurerm_key_vault.kv.id
  role_definition_name = "Key Vault Administrator"
  principal_id = var.admin_object_id
}
