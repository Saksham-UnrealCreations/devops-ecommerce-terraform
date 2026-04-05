# Terraform Bootstrap

This directory creates the initial Terraform backend resources:
- S3 bucket for Terraform remote state
- optional KMS key for encryption

This step uses local state first.
After creation, the main environment Terraform is configured to use the S3 backend.