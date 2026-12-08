# Terraform – AWS EC2 & Docker Setup

## Overview

This project uses Terraform to provision an AWS EC2 instance named `builder` and automatically install Docker and Docker Compose.

It demonstrates Infrastructure as Code (IaC), AWS resource provisioning, SSH key management, security groups, and automated instance configuration.

## Infrastructure

Terraform creates:

- AWS EC2 instance (`t3.micro`)
- VPC and public subnet
- Internet Gateway and route table
- Security group allowing SSH (22) and application access (5001)
- RSA SSH key pair
- Automatic Docker and Docker Compose installation using EC2 user data

## Project Structure

```text
Terraform-Project/
├── .terraform.lock.hcl
├── provider.tf
├── vars.tf
├── main.tf
├── vpc.tf
├── security.tf
├── key.tf
├── outputs.tf
└── .gitignore
```

## Prerequisites

- AWS account
- AWS credentials with permissions to create the required resources
- Terraform installed
- SSH client

## Note
- AWS Region: us-east-1 (default region).
- NEED to configure CIDRS RANGE!:
"export TF_VAR_allowed_ingress_cidrs='["YOUR_IP_ADRESS/32"]'"

## Usage

### 1. Clone the repository

```bash
git clone https://github.com/LizaSaitov/Terraform-Project.git
cd Terraform-Project
```

### 2. Configure AWS credentials

Provide the AWS credentials required by the Terraform variables:

```bash
export TF_VAR_AWS_ACCESS_KEY="your-access-key"
export TF_VAR_AWS_SECRET_KEY="your-secret-key"
export TF_VAR_AWS_SESSION_TOKEN="your-session-token"
```

For temporary AWS credentials, include the session token. Configure the region and allowed ingress CIDRs as required by your environment.

### 3. Initialize Terraform

```bash
terraform init
```

### 4. Review and create infrastructure

```bash
terraform plan
terraform apply
```

Review the proposed changes and confirm the deployment.

### 5. Access the EC2 instance

Get the public IP:

```bash
terraform output ec2_public_ip
```

Connect using the generated SSH key:

```bash
ssh -i builder-key.pem ec2-user@<EC2_PUBLIC_IP>
```

Verify Docker installation:

```bash
docker --version
docker compose version
sudo systemctl status docker
```

## Cleanup

To remove the AWS resources created by Terraform:

```bash
terraform destroy
```

Review and confirm before destroying resources.

## Security Notes

- Restrict inbound access to trusted IP addresses.
- Never commit AWS credentials, SSH private keys, or Terraform state files.
- Keep `builder-key.pem` private.
