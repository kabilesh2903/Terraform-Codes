resource "aws_internet_gateway" "main_igw" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = var.igw_tag_name
  }
}

### Variables ###

variable "igw_tag_name" {
  description = "The name tag for the Internet Gateway"
  type        = string
}