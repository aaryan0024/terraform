terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.10.0"
    }
  }
  backend "s3" {
    bucket = "aaryan-state-bucket"
    key = "terraform.tfstate"
    region = "us-east-2"
    dynamodb_table = "aaryan-state-table"
  }
}
