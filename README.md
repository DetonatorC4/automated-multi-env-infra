# Automated Multi-Environment Infrastructure

A complete Infrastructure as Code (IaC) solution that automates the provisioning and configuration of AWS infrastructure across multiple environments (development, test, and production) using Terraform and Ansible.

## 🏗️ Architecture Overview

This project creates a scalable, multi-environment AWS infrastructure with the following components:

### Infrastructure Components
- **EC2 Instances**: Auto-scaled instances per environment with proper security groups
- **S3 Buckets**: Environment-specific storage buckets
- **DynamoDB Tables**: NoSQL database tables for each environment
- **VPC & Security Groups**: Network isolation and security configurations
- **SSH Key Pairs**: Secure access management

### Environment Specifications
| Environment | EC2 Instances | Instance Type | Volume Size | 
|-------------|---------------|---------------|-------------|
| Development | 2             | t2.micro      | 10 GB       |
| Test        | 2             | t2.micro      | 15 GB       |
| Production  | 3             | t2.micro      | 20 GB       |

## 🛠️ Technology Stack

- **Infrastructure Provisioning**: Terraform
- **Configuration Management**: Ansible
- **Cloud Provider**: AWS (ap-south-1 region)
- **Web Server**: Nginx
- **Operating System**: Ubuntu (AMI: ami-0f918f7e67a3323f0)

## 📁 Project Structure

```
├── terraform/
│   ├── main.tf                    # Main Terraform configuration
│   ├── provider.tf                # AWS provider configuration
│   ├── terraform.tf               # Terraform version constraints
│   ├── automated-infra-key*       # SSH key pair files
│   └── app-infra/                 # Modular infrastructure components
│       ├── ec2.tf                 # EC2 instances and security groups
│       ├── s3.tf                  # S3 bucket configuration
│       ├── dynamodb.tf            # DynamoDB table configuration
│       ├── variable.tf            # Input variables
│       └── output.tf              # Output values
├── ansible/
│   ├── inventories/               # Environment-specific inventory files
│   │   ├── dev                    # Development environment hosts
│   │   ├── test                   # Test environment hosts
│   │   └── prod                   # Production environment hosts
│   ├── playbooks/
│   │   ├── install_nginx.yml      # Main Nginx installation playbook
│   │   └── nginx-role/            # Ansible role for Nginx setup
│   │       ├── tasks/main.yml     # Installation and configuration tasks
│   │       ├── files/index.html   # Custom web page
│   │       ├── handlers/main.yml  # Service handlers
│   │       └── defaults/main.yml  # Default variables
│   └── update_inventories.sh      # Script to update inventory with Terraform outputs
└── README.md
```

## 🚀 Getting Started

### Prerequisites

1. **AWS CLI** configured with appropriate credentials
2. **Terraform** (v1.0+)
3. **Ansible** (v2.9+)
4. **jq** (for JSON parsing in update script)
5. **SSH key pair** for EC2 access

### Installation Steps

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd automated-multi-env-infra
   ```

2. **Generate SSH key pair** (if not already present):
   ```bash
   ssh-keygen -t rsa -b 2048 -f terraform/automated-infra-key
   ```

3. **Initialize and apply Terraform**:
   ```bash
   cd terraform
   terraform init
   terraform plan
   terraform apply
   ```

4. **Update Ansible inventories** with Terraform outputs:
   ```bash
   cd ../ansible
   chmod +x update_inventories.sh
   ./update_inventories.sh
   ```

5. **Configure servers with Ansible**:
   ```bash
   # For development environment
   ansible-playbook -i inventories/dev playbooks/install_nginx.yml
   
   # For test environment
   ansible-playbook -i inventories/test playbooks/install_nginx.yml
   
   # For production environment
   ansible-playbook -i inventories/prod playbooks/install_nginx.yml
   ```

## 🔧 Configuration

### Terraform Variables

The infrastructure can be customized by modifying the variables in `terraform/main.tf`:

- `env`: Environment name (dev/test/prod)
- `bucket_name`: S3 bucket base name
- `instance_count`: Number of EC2 instances
- `instance_type`: EC2 instance type
- `instance_volume_size`: Root volume size in GB

### Ansible Configuration

- **Inventory files**: Located in `ansible/inventories/`
- **Nginx role**: Customizable in `ansible/playbooks/nginx-role/`
- **Web content**: Modify `ansible/playbooks/nginx-role/files/index.html`

### Security Groups

The security groups are configured to allow:
- SSH (port 22) from anywhere
- HTTP (port 80) from anywhere
- HTTPS (port 443) from anywhere
- All outbound traffic

## 📊 Infrastructure Outputs

After successful Terraform deployment, you'll get:
- Public IP addresses for all EC2 instances in each environment
- S3 bucket names for each environment
- DynamoDB table names for each environment

## 🔄 Automation Features

1. **Multi-Environment Support**: Separate infrastructure stacks for dev, test, and prod
2. **Modular Design**: Reusable Terraform modules for consistent deployments
3. **Inventory Auto-Update**: Script to automatically update Ansible inventories from Terraform outputs
4. **Idempotent Configuration**: Ansible ensures consistent server configuration

## 🛡️ Security Considerations

- SSH key pairs are used for secure EC2 access
- Security groups restrict access to necessary ports only
- Each environment is isolated with separate resources
- Private keys should be kept secure and not committed to version control

## 🚨 Important Notes

1. **Cost Management**: Remember to destroy resources when not needed:
   ```bash
   cd terraform
   terraform destroy
   ```

2. **State Management**: Terraform state files contain sensitive information. Consider using remote state storage for production.

3. **Key Management**: The SSH private key path in inventory files may need adjustment based on your setup.
