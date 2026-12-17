# Terraform

1. Copy this folder's contents, including `.github/`, into your GitHub repository root.
2. Configure [Azure OIDC authentication](https://learn.microsoft.com/en-us/azure/developer/github/connect-from-azure-openid-connect) for that repository's `main` branch; give the identity **Contributor** on the target subscription.
3. Add Actions variables: `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID`.
4. Push to `main`, then select **Actions > Manage Resource Group Demo > Run workflow** on `main`.

The [Manage Resource Group Demo workflow](.github/workflows/manage-resource-group.yml) uses [basics/main.tf](basics/main.tf) to create and leave `rg-pro2004-iac`. No storage account is needed. Runner state is lost after each job, so existing groups are imported before planning. This is a resource-group demo; shared infrastructure needs persistent state.

- [Web app module](modules/web-app/)
- [Development environment](environments/development/)
