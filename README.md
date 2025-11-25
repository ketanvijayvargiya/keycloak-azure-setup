# Keycloak on Azure with PostgreSQL - Terraform Deployment

This Terraform configuration deploys Keycloak identity and access management solution on Azure with PostgreSQL database backend.

## Resources Created

- **Resource Group**: Container for all resources
- **Azure PostgreSQL Flexible Server**: Managed PostgreSQL database
- **PostgreSQL Database**: Keycloak database
- **App Service Plan**: Linux-based hosting plan
- **Linux Web App**: Keycloak application running in a container

## Prerequisites

1. Azure subscription
2. Azure CLI installed and authenticated (`az login`)
3. Terraform installed (>= 1.0)

## Quick Start

### 1. Clone or create the configuration files

Ensure you have all the Terraform files in your directory:
- `main.tf`
- `variables.tf`
- `outputs.tf`
- `terraform.tfvars.example`

### 2. Create your variables file

```powershell
Copy-Item terraform.tfvars.example terraform.tfvars
```

Edit `terraform.tfvars` and set your values:
- `keycloak_app_name`: Must be globally unique
- `postgresql_admin_password`: Strong password for PostgreSQL
- `keycloak_admin_password`: Strong password for Keycloak admin

### 3. Initialize Terraform

```powershell
terraform init
```

### 4. Review the deployment plan

```powershell
terraform plan
```

### 5. Deploy

```powershell
terraform apply
```

Type `yes` when prompted to confirm.

### 6. Access Keycloak

After deployment completes, Terraform will output the URLs:
- **Keycloak Admin Console**: `https://<your-app-name>.azurewebsites.net/admin`
- **Keycloak Application**: `https://<your-app-name>.azurewebsites.net`

Login with the admin credentials you set in `terraform.tfvars`.

## Important Variables

| Variable | Description | Required | Default |
|----------|-------------|----------|---------|
| `keycloak_app_name` | Globally unique name for the web app | Yes | - |
| `postgresql_admin_password` | PostgreSQL admin password | Yes | - |
| `keycloak_admin_password` | Keycloak admin password | Yes | - |
| `location` | Azure region | No | East US |
| `resource_group_name` | Resource group name | No | rg-keycloak |

## Security Considerations

- Store passwords securely (use Azure Key Vault or environment variables)
- The PostgreSQL firewall is configured to allow Azure services
- HTTPS is enforced on the web app
- Consider using managed identities for production deployments

## Cleanup

To destroy all resources:

```powershell
terraform destroy
```

## Customization

You can customize the deployment by modifying variables in `terraform.tfvars`:
- Change SKU sizes for cost optimization
- Adjust PostgreSQL storage and backup settings
- Update tags for resource organization
- Specify different Keycloak version

## Troubleshooting

**App doesn't start**: Check the App Service logs in Azure Portal
**Database connection issues**: Verify firewall rules and credentials
**Keycloak not accessible**: Wait 5-10 minutes after deployment for the container to fully start

## Cost Estimation

Approximate monthly cost (may vary by region):
- PostgreSQL Flexible Server (B1ms): ~$15-30/month
- App Service Plan (B2): ~$55/month
- Total: ~$70-85/month

## Support

For Keycloak documentation: https://www.keycloak.org/documentation
For Azure support: https://docs.microsoft.com/azure
