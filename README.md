# Iac-cloud-provision

Terraform starter configuration that creates:

- An Amazon Linux 2023 EC2 instance in the default VPC, without a public IP or inbound access.
- An S3 bucket with versioning, server-side encryption, and public access blocked.

## Prerequisites

- Terraform 1.5 or later
- AWS CLI configured with credentials that can create EC2 and S3 resources
- A default VPC and at least one subnet in the selected AWS region
- A globally unique S3 bucket name

Terraform uses the standard AWS credential chain. Do not put AWS access keys in these files.

## Run

From this directory, copy `terraform.tfvars.example` to `terraform.tfvars` and set `bucket_name` to a globally unique name. Then run:

```powershell
terraform init
terraform plan
terraform apply
```

Terraform prints the EC2 instance ID, private IP, and S3 bucket name after applying.

To remove the resources when you are finished:

```powershell
terraform destroy
```

The S3 bucket is not force-deleted. Empty it before destroying the configuration if it contains objects.
