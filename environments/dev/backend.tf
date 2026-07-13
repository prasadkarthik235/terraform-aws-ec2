terraform {

  backend "s3" {

    bucket = "karthik-terraform-state-2026"
    key    = "dev/ec2.tfstate"
    region = "us-east-1"

    dynamodb_table = "terraform-locks"

    encrypt = true
  }
}