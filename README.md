# Azure VMs Terraform Deployment

This Terraform configuration deploys 3 Azure Linux VMs in the same Virtual Network with a modular structure.

## Architecture

- **Resource Group**: Container for all resources
- **Virtual Network**: Shared VNet for all VMs (10.0.0.0/16)
- **Subnet**: Single subnet for the VMs (10.0.1.0/24)
- **Network Security Group**: Controls inbound/outbound traffic
- **3 Linux VMs**: Ubuntu 22.04 LTS VMs in the same subnet

## Project Structure

```
.
├── main.tf                 # Main configuration file
├── variables.tf            # Variable declarations
├── outputs.tf              # Output values
├── terraform.tfvars.example # Example variable values
├── README.md               # This file
└── modules/
    └── vm/                 # VM module
        ├── main.tf         # VM resources
        ├── variables.tf    # VM variables
        └── outputs.tf      # VM outputs
```

## Prerequisites

1. [Terraform](https://www.terraform.io/downloads.html) >= 1.0
2. [Azure CLI](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
3. Active Azure subscription

## Usage

1. **Login to Azure**:
   ```bash
   az login
   ```

2. **Create terraform.tfvars**:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
   
   Edit `terraform.tfvars` and set your values, especially `admin_password`.

3. **Initialize Terraform**:
   ```bash
   terraform init
   ```

4. **Review the plan**:
   ```bash
   terraform plan
   ```

5. **Apply the configuration**:
   ```bash
   terraform apply
   ```

6. **View outputs**:
   ```bash
   terraform output
   ```

## Security Notes

- Default NSG allows SSH (port 22) from anywhere - restrict this in production
- Admin password authentication is enabled - consider using SSH keys instead
- Store sensitive values in Azure Key Vault or use environment variables

## Clean Up

To destroy all resources:
```bash
terraform destroy
```

## Customization

### VM Configuration
Edit `variables.tf` to customize:
- VM size (`vm_size`)
- VNet address space
- Number of VMs (add/remove module blocks in `main.tf`)
- Location/region

### Adding SSH Key Authentication

Replace password authentication with SSH keys by modifying `modules/vm/main.tf`:

```hcl
resource "azurerm_linux_virtual_machine" "main" {
  # ... other config ...
  disable_password_authentication = true

  admin_ssh_key {
    username   = var.admin_username
    public_key = file("~/.ssh/id_rsa.pub")
  }
}
```

## Outputs

After successful deployment, you'll see:
- Resource group name
- VNet name and ID
- Private and public IP addresses for each VM

## Cost Estimation

Standard_B2s VMs cost approximately $30-40/month each. Adjust `vm_size` variable for different pricing.
