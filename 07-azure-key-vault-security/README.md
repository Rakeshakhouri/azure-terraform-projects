# 07-azure-key-vault-security

## What this deploys
Creates an Azure Key Vault with RBAC authorization, purge protection and soft delete. No secret values are committed to source control.

**Azure resources:** Resource Group, Key Vault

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
