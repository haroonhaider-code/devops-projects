# 06 — Terraform AWS Infrastructure

[← All projects](../README.md)

Provision AWS infrastructure as code: a VPC, public subnet, internet
gateway, security group, and an EC2 instance running Nginx.

## Files

- `main.tf` — provider, VPC, subnet, IGW, route table, security group, EC2.
- `variables.tf` — region, CIDRs, instance type, AMI, key pair, allowed SSH CIDR.
- `outputs.tf` — instance public IP and URL.

## Prerequisites

- Terraform installed
- An AWS sandbox account with credentials in your environment (never in `.tf` files)
- A key pair created in the target region

## Run it

```bash
# Configure AWS credentials first (aws configure / environment variables).
# Never hard-code access keys in .tf files.
terraform init
terraform plan
terraform apply
```

Set your own values in a `terraform.tfvars` file (do not commit it if it
contains anything sensitive), for example:

```hcl
key_name        = "my-key-pair"
allowed_ssh_cidr = "203.0.113.10/32"  # your IP only
```

Destroy the lab when done: `terraform destroy`.

## What I learned

- Remote state (S3 + DynamoDB lock) is essential as soon as more than
  one person runs Terraform.
- Variables with defaults for lab values, and no defaults for anything
  sensitive, keep plans safe and readable.
- `terraform plan` before every apply catches surprise replacements.

## Cleanup & cost

Run `terraform destroy` when the lab is done and confirm in the console that the EC2 instance and VPC are gone. State files stay local and are git-ignored; never commit them.
