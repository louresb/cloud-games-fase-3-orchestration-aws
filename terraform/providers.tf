# Provider and Terraform settings for the initial scaffold.
#
# Intended use:
# - Keep provider setup isolated and easy to read.
# - Allow gradual growth without introducing modules early.

terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}
