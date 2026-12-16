# Bicep

1. Copy this folder's contents locally and open a terminal in `basics/`.
2. Log in with `az login`, then select your subscription with `az account set --subscription YOUR-SUBSCRIPTION-ID`.
3. Compile the template with `az bicep build --file main.bicep`.
4. Preview with `az deployment sub what-if --subscription YOUR-SUBSCRIPTION-ID --location westeurope --template-file main.bicep`. Review the changes, then replace `what-if` with `create` to deploy.

The example uses [basics/main.bicep](basics/main.bicep) to create and leave `rg-pro2004-iac`. No storage account or separate state file is needed. Use a distinct group name if Terraform already manages that group.

- [Web app module](modules/web-app.bicep)
- [Development environment inputs](environments/development.bicepparam.example)
