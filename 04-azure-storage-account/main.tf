resource "azurerm_resource_group" "rg" { name = "${var.project_name}-rg"
  location = var.location }
resource "azurerm_storage_account" "sa" {
  name = lower(replace("${var.project_name}${substr(sha256(var.project_name), 0, 8)}", "-", ""))
  resource_group_name = azurerm_resource_group.rg.name
  location = var.location
  account_tier = var.account_tier
  account_replication_type = var.replication_type
  account_kind = "StorageV2"
  min_tls_version = "TLS1_2"
  allow_nested_items_to_be_public = false
  public_network_access_enabled = true
  blob_properties { versioning_enabled = true
  delete_retention_policy { days = 7 } }
}
resource "azurerm_storage_container" "container" {
  name = "application-data"
  storage_account_id = azurerm_storage_account.sa.id
  container_access_type = "private"
}
resource "azurerm_storage_management_policy" "policy" {
  storage_account_id = azurerm_storage_account.sa.id
  rule {
    name = "tier-old-block-blobs"
  enabled = true
  filters { blob_types = ["blockBlob"] }
    actions { base_blob { tier_to_cool_after_days_since_modification_greater_than = 30
      tier_to_archive_after_days_since_modification_greater_than = 90
      delete_after_days_since_modification_greater_than = 365 } }
  }
}
