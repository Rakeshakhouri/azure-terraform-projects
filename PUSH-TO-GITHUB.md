# Push this repository to your existing GitHub account

1. Create a **new empty repository** under your existing GitHub account `Rakeshakhouri`, for example `azure-terraform-10-projects`. Do not initialize it with a README, license or .gitignore.
2. Open PowerShell in this extracted folder.
3. Run:

```powershell
git init
git add .
git status
git commit -m "Add 10 Azure Terraform projects with Azure DevOps pipelines"
git branch -M main
git remote add origin https://github.com/Rakeshakhouri/azure-terraform-10-projects.git
git push -u origin main
```

If `origin` already exists, check it with `git remote -v`; update it only if it points to the wrong repository:
```powershell
git remote set-url origin https://github.com/Rakeshakhouri/azure-terraform-10-projects.git
```

GitHub will prompt for browser authentication if Git Credential Manager is configured. Do not paste a GitHub token into chat or commit it to the repository.
