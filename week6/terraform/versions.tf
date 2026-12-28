terraform {
  required_version = ">=1.15"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>6.23"
    }
  }

  backend "s3" {
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
    # bucket and key come from the backend.hcl
  }
}

provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Course    = "devops-for-beginners"
      Owner     = var.owner
      ManagedBy = "terraform"
    }
  }
}
