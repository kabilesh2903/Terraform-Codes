resource "aws_vpc" "main_vpc" {
  cidr_block           = var.vpc_cidr
  enable_dns_hostnames = var.vpc_dns_hostname
  enable_dns_support   = var.vpc_dns_support

  tags = {
    "Name"       = var.vpc_tag_name
    "CostCentre" = var.vpc_costcentre_name
    "ManagedBy"  = "Terraform"
  }
}

### Variables ###

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "vpc_dns_hostname" {
  description = "A boolean flag to enable/disable DNS hostnames in the VPC"
  type        = bool
}

variable "vpc_dns_support" {
  description = "A boolean flag to enable/disable DNS support in the VPC"
  type        = bool
}

variable "vpc_costcentre_name" {
  description = "The cost center name for resource tagging and billing"
  type        = string
}

variable "vpc_tag_name" {
  description = "The name tag for the VPC resource"
  type        = string
}