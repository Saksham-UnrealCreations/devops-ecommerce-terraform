terraform {
  required_version = ">= 1.5.0"

  backend "s3" {
    bucket = "ecom-tfstate-2026"
    key    = "env/dev/terraform.tfstate"
    region = "us-east-1"
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}