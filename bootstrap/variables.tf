variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "project_name" {
  description = "Project name prefix"
  type        = string
}

variable "tfstate_bucket_name" {
  description = "Globally unique S3 bucket name for Terraform state"
  type        = string
}

variable "enable_kms" {
  description = "Whether to create a KMS key for S3 encryption"
  type        = bool
  default     = true
}