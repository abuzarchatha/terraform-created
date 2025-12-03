/* Terraform configuration has been split into multiple files for clarity:
   - `provider.tf`        : provider and terraform settings
   - `data_sources.tf`    : AMI + availability zone data sources
   - `networking.tf`      : VPC, subnet, IGW, route table, association
   - `security.tf`        : security group
   - `compute.tf`         : EC2 instance
   - `s3.tf`              : S3 bucket + settings
   - `variables.tf`       : input variables (kept)
   - `outputs.tf`         : outputs (kept)

   This file intentionally left as a pointer. All resources live in the files above.
*/

