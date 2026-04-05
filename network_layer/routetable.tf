### Default Route Table ###
# Manages the implicit routing for the VPC
resource "aws_default_route_table" "main_default" {
  default_route_table_id = aws_vpc.main_vpc.id

  tags = {
    Name = "default-private-rt"
  }
}

resource "aws_route" "default_nat_route" {
  route_table_id         = aws_default_route_table.main_default.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main_nat_gateway.id
}

resource "aws_route" "default_peering_route" {
  route_table_id            = aws_default_route_table.main_default.id
  destination_cidr_block    = "10.0.0.0/16"
  vpc_peering_connection_id = var.peering_connection_id
}

### Public Route Table ###
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = var.public_route_table_name
  }
}

resource "aws_route" "public_internet_access" {
  route_table_id         = aws_route_table.public.id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = aws_internet_gateway.main_igw.id
}

resource "aws_route_table_association" "public_association" {
  for_each       = toset(var.public_subnet_association)
  route_table_id = aws_route_table.public.id
  subnet_id      = aws_subnet.main_subnet[each.key].id
}

### Private Route Table ###
resource "aws_route_table" "private" {
  vpc_id = aws_vpc.main_vpc.id

  tags = {
    Name = var.private_route_table_name
  }
}

resource "aws_route" "private_nat_access" {
  route_table_id         = aws_route_table.private.id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = aws_nat_gateway.main_nat_gateway.id
}

resource "aws_route" "vgw_routes" {
  for_each = var.vgw_routes

  route_table_id         = aws_route_table.private.id
  destination_cidr_block = each.key
  gateway_id             = each.value
}

resource "aws_route_table_association" "private_association" {
  for_each       = toset(var.private_subnet_association)
  route_table_id = aws_route_table.private.id
  subnet_id      = aws_subnet.main_subnet[each.key].id
}