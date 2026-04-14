terraform {
  required_version = ">= 1.5.0"
  backend "remote" {
    hostname     = "app.terraform.io"
    organization = "my-terraform-aws-projects-2025"

    workspaces {
      name = "Advanced-CI-CD-with-DevOps-Tools"
    }
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "Advanced-CI-CD-Pipeline-with-Major-DevOps-Tools"
      Environment = "Development"
      Owner       = "ShenLoong"
      ManagedBy   = "Terraform"
      CostCenter  = "DevOps-Projects"
    }
  }
}
