# 10-azure-landing-zone

## What this deploys
Subscription-scoped starter landing zone: resource group, policy assignment requiring secure transfer for storage, and a baseline Log Analytics workspace. Management-group hierarchy and enterprise connectivity are intentionally customer-specific.

**Azure resources:** Resource Group, Log Analytics Workspace, Azure Policy Assignment

## Prerequisites
- Azure subscription and permissions to create the listed resources.
- Azure CLI, Terraform >= 1.6, and an Azure DevOps service connection using workload identity federation (recommended).
- For SSH projects, provide a valid SSH public key. Restrict SSH source IP before use.

## Deploy locally
```bash
az login
az account set --subscription "<SUBSCRIPTION_ID>"
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars; supply sensitive values via environment or a secure secret store.
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
```

## Destroy lab resources
```bash
terraform destroy
```
Review the plan carefully before applying or destroying. Resources can incur Azure charges. Do not use sample credentials or placeholder IDs.
