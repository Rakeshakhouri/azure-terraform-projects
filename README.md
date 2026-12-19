# 10 Azure Terraform Projects + Azure DevOps Pipelines

A portfolio repository containing ten independent Terraform examples. Each project has its own Terraform files, example variables, README and Azure DevOps pipeline YAML.

## Projects
- [01-azure-3-tier-infrastructure](./01-azure-3-tier-infrastructure/README.md) — Deploys a segmented Azure network with web, app and data subnets, NSGs, Linux VMs, and a public load balancer.
- [02-azure-virtual-machines](./02-azure-virtual-machines/README.md) — Creates a Linux VM with a NIC, NSG, managed OS disk and SSH key authentication.
- [03-azure-aks-cluster](./03-azure-aks-cluster/README.md) — Deploys an AKS cluster with system-assigned identity, Azure CNI overlay and a dedicated node pool.
- [04-azure-storage-account](./04-azure-storage-account/README.md) — Creates a private StorageV2 account, blob container and lifecycle management policy.
- [05-azure-app-service](./05-azure-app-service/README.md) — Deploys a Linux App Service Plan and a Linux Web App with HTTPS-only and managed identity.
- [06-azure-hub-spoke-network](./06-azure-hub-spoke-network/README.md) — Creates hub and spoke virtual networks with bidirectional VNet peering and a central hub subnet reserved for network appliances.
- [07-azure-key-vault-security](./07-azure-key-vault-security/README.md) — Creates an Azure Key Vault with RBAC authorization, purge protection and soft delete. No secret values are committed to source control.
- [08-azure-sql-database](./08-azure-sql-database/README.md) — Deploys Azure SQL logical server and a small general-purpose database with Entra administrator and TLS enforcement.
- [09-azure-monitoring](./09-azure-monitoring/README.md) — Creates a Log Analytics workspace, an action group and a metric alert for a demo App Service CPU metric.
- [10-azure-landing-zone](./10-azure-landing-zone/README.md) — Subscription-scoped starter landing zone: resource group, policy assignment requiring secure transfer for storage, and a baseline Log Analytics workspace. Management-group hierarchy and enterprise connectivity are intentionally customer-specific.

## Important setup before running
1. Create an Azure Resource Manager service connection in Azure DevOps using workload identity federation (recommended).
2. Replace `REPLACE_WITH_SERVICE_CONNECTION_NAME` in each project's `azure-pipelines.yml`.
3. Create an Azure DevOps Environment named `azure-terraform-approval` and configure manual approval checks.
4. For state, configure an Azure Storage backend per project before production use. The sample pipelines use local state for simplicity; do not use local state for team/production deployments. See the backend example below.
5. Add required project-specific values as secret pipeline variables or variable groups. Never commit `terraform.tfvars`, passwords, private keys, client secrets, or state files.
6. Create ten pipelines, each pointing to its matching `azure-pipelines.yml`, or use one pipeline per project folder.

## Recommended remote backend (configure separately per project)
Create a storage account/container first, then add this to `versions.tf` in the relevant project and set unique key:
```hcl
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-terraform-state"
    storage_account_name = "REPLACE_WITH_UNIQUE_STORAGE_ACCOUNT"
    container_name       = "tfstate"
    key                  = "project-01.tfstate"
    use_azuread_auth     = true
  }
}
```
The Azure service connection identity needs Storage Blob Data Contributor on the state container. `terraform init -reconfigure` after adding backend.

## CI/CD behavior
- PR and main branch path filters are scoped to the project folder.
- Validate runs fmt, init (backend disabled) and validate.
- Plan runs against the configured Azure service connection and publishes the binary plan as a pipeline artifact.
- Apply runs only from `main`, downloads that exact plan artifact, and targets an Environment where you should configure approval checks.

## Security and cost notes
- These examples are starter portfolio labs, not a fully governed enterprise production landing zone.
- Review region/SKU availability and quota before apply. AKS, SQL, VMs, App Service and networking may incur charges.
- Restrict inbound management ports to your own public IP. The VM example has an explicit placeholder NSG source rule; replace it before deployment.
- Key Vault and SQL examples require tenant/object IDs and appropriate role permissions.
- Landing Zone example is subscription-scoped and needs policy assignment permission; real enterprise landing zones need management group hierarchy, connectivity, identity, policy initiatives and customer-specific design.
- Do not run all ten applies without reviewing costs. Destroy lab resources when finished.
