variable "location" { type = string
  default = "Central India" }
variable "project_name" { type = string
  default = "kv-lab" }
variable "tenant_id" { type = string
  description = "Entra tenant ID" }
variable "admin_object_id" { type = string
  description = "Object ID to receive Key Vault Administrator role" }
