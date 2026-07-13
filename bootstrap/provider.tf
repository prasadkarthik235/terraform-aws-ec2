provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "Terraform-POC"
      Environment = "Bootstrap"
      ManagedBy   = "Terraform"
      Owner       = "Karthik"
    }
  }
}