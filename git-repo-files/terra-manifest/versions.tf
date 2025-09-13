#Terraform Block
terraform {
  required_version = ">=1.0"
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.10.0"
    }
    null = {
      source = "hashicorp/null"
      version = "~> 3.0"
    }
    random = {
      source = "hashicorp/random"
      version = "~> 3.0"
    }
  }
  #Adding backend as s3 for Remote state storage
  backend "s3" {}
}

#Provider Block
provider "aws" {
  region = var.aws_region
  profile = "default"
}

#Create Random pet Resources
resource "random_pet" "this" {
  length = 2