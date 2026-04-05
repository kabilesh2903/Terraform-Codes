# 1. VPC ID:
output "vpc_id" {
  description = "The ID of the VPC"
  value       = aws_vpc.main_vpc.id
}

# 2. Public Subnets:
output "public_subnet_ids" {
  description = "List of IDs of public subnets"
  value       = {
    "public_subnet_1" = aws_subnet.main_subnet["public_subnet_1"].id
    "public_subnet_2" = aws_subnet.main_subnet["public_subnet_2"].id
    "public_subnet_3" = aws_subnet.main_subnet["public_subnet_3"].id
  }
}

# 3. Private Subnets:
output "private_subnet_ids" {
  description = "List of IDs of private subnets"
  value       = {
    "private_subnet_1" = aws_subnet.main_subnet["private_subnet_1"].id
    "private_subnet_2" = aws_subnet.main_subnet["private_subnet_2"].id
    "private_subnet_3" = aws_subnet.main_subnet["private_subnet_3"].id
    "private_subnet_4" = aws_subnet.main_subnet["private_subnet_4"].id
    "private_subnet_5" = aws_subnet.main_subnet["private_subnet_5"].id
    "private_subnet_6" = aws_subnet.main_subnet["private_subnet_6"].id
  }
}

# 4. Security Group IDs:
output "security_group_id" {
  description = "Security group ID"
  value       = {
    "private_sg_1" = aws_security_group.Private_SG1
  }
}