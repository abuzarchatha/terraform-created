# AWS Terraform Infrastructure

This repository contains Terraform configuration to provision AWS infrastructure including EC2 instances and S3 buckets.

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- AWS Account with appropriate permissions
- AWS CLI configured with credentials

## Configuration Structure

- `provider.tf` - AWS provider and Terraform version configuration
- `data_sources.tf` - AMI and availability zone data sources
- `networking.tf` - VPC, subnet, internet gateway, and route tables
- `security.tf` - Security groups
- `compute.tf` - EC2 instance configuration
- `s3.tf` - S3 bucket configuration with versioning
- `variables.tf` - Input variables with defaults
- `outputs.tf` - Output values (instance IDs, IP addresses, bucket details)

## Usage

### Initialize Terraform

```bash
terraform init
```

### Plan Infrastructure

```bash
terraform plan
```

### Apply Configuration

```bash
terraform apply
```

To approve automatically without prompt:

```bash
terraform apply -auto-approve
```

### Destroy Infrastructure

```bash
terraform destroy
```

## Variables

Override default variables using `-var` flag or `terraform.tfvars` file:

```bash
terraform apply -var="aws_region=us-west-2" -var="s3_bucket_name=my-unique-bucket"
```

### Available Variables

- `aws_region` - AWS region (default: `us-east-1`)
- `s3_bucket_name` - S3 bucket name (default: `my-terraform-bucket-hamza`)

## Outputs

After applying, the following outputs are available:

- `instance_id` - EC2 instance ID
- `instance_public_ip` - Public IP address of the EC2 instance
- `instance_private_ip` - Private IP address of the EC2 instance
- `s3_bucket_name` - S3 bucket name
- `s3_bucket_arn` - S3 bucket ARN

## Security Notes

- **Never commit** `terraform.tfstate` or `*.tfvars` files to Git
- Use `.gitignore` to exclude sensitive files (included in this repo)
- For production, use remote state with S3 backend and DynamoDB locking
- Restrict IAM permissions to least privilege required

## AWS Resources Created

1. **VPC** - Virtual Private Cloud (10.0.0.0/16)
2. **Subnet** - Public subnet (10.0.1.0/24)
3. **Internet Gateway** - For outbound internet access
4. **Route Table** - Routes traffic to IGW
5. **Security Group** - Allows all TCP ports (consider restricting in production)
6. **EC2 Instance** - t3.micro instance with Amazon Linux 2
7. **S3 Bucket** - Private bucket with versioning enabled and public access blocked

## Backend Configuration

By default, this uses local state file (`terraform.tfstate`). For team environments, configure a remote backend:

```terraform
terraform {
  backend "s3" {
    bucket         = "your-state-bucket"
    key            = "terraform/state"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-locks"
  }
}
```

## Contributing

1. Test changes with `terraform plan`
2. Ensure code passes `terraform validate` and `terraform fmt`
3. Document any new variables or outputs

## License

This project is provided as-is for educational and development purposes.
