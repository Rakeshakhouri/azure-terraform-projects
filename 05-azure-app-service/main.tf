resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_service_plan" "plan" {
  name = "${var.project_name}-plan"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  os_type = "Linux"
  sku_name = var.sku_name
}
resource "azurerm_linux_web_app" "app" {
  name = "${var.project_name}-${substr(sha256(var.project_name), 0, 6)}"
  location = var.location
  resource_group_name = azurerm_resource_group.rg.name
  service_plan_id = azurerm_service_plan.plan.id
  https_only = true
  identity { type = "SystemAssigned" }
  site_config { always_on = true
  minimum_tls_version = "1.2"
  application_stack { node_version = "20-lts" } }
  app_settings = { "WEBSITE_RUN_FROM_PACKAGE" = "1" }
}
