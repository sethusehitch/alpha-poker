terraform {
  required_version = ">= 1.8.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region              = var.aws_region
  profile             = var.aws_profile
  allowed_account_ids = ["134748918426"]

  default_tags {
    tags = {
      Application = "alpha-poker"
      Environment = var.environment
      ManagedBy   = "terraform"
    }
  }
}
