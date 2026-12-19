resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_mssql_server" "sql" {
  name = "${var.project_name}-${substr(sha256(var.project_name), 0, 6)}"
  resource_group_name = azurerm_resource_group.rg.name
  location = var.location
  version = "12.0"
  administrator_login = var.sql_admin_login
  administrator_login_password = var.sql_admin_password
  minimum_tls_version = "1.2"
  azuread_administrator {
    login_username = var.entra_admin_login
  object_id = var.entra_admin_object_id
    tenant_id = var.entra_admin_tenant_id
  }
}
resource "azurerm_mssql_database" "db" {
  name = "${var.project_name}-db"
  server_id = azurerm_mssql_server.sql.id
  sku_name = "Basic"
  max_size_gb = 2
  zone_redundant = false
  short_term_retention_policy { retention_days = 7 }
}
