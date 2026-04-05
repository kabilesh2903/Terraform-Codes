terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "6.34.0"
    }
  }
  backend "http" {} # This tells Terraform to look for GitLab
}
provider "aws" {
  region = "us-east-1" # Replace with your actual region
}