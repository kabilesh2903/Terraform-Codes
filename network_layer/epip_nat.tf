# 1. Create an Elastic IP (EIP) for the NAT Gateway
# This provides a static public IP address for your NAT Gateway.
resource "aws_eip" "main_nat_eip" {
  domain = "vpc"

  tags = {
    Name = var.eip_name
  }
}

# 2. Create the NAT Gateway
# This must be placed in a PUBLIC subnet to route traffic to the Internet Gateway.
resource "aws_nat_gateway" "main_nat_gateway" {
  allocation_id = aws_eip.main_nat_eip.id
  subnet_id     = aws_subnet.main_subnet["public_subnet_2"].id # Matches your updated subnet keys

  tags = {
    Name = var.nat_name
  }

  # Ensures the Internet Gateway is created before the NAT Gateway attempts to provision.
  depends_on = [aws_internet_gateway.main_igw]
}

### Variables ###

variable "eip_name" {
  description = "The name tag for the Elastic IP"
  type        = string
}

variable "nat_name" {
  description = "The name tag for the NAT Gateway"
  type        = string
}