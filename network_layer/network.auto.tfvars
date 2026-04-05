### VPC Configuration ###
vpc_cidr            = "10.0.0.0/22"
vpc_dns_hostname    = true
vpc_dns_support     = true
vpc_costcentre_name = "Infrastructure-Core"
vpc_tag_name        = "main-production-vpc"

### Subnet Configurations ###
# A map of objects to handle dynamic subnet creation across multiple AZs
subnet_config = {
  "private_default" = {
    az          = "us-east-1f"
    subnet_cidr = "10.0.3.0/26"
    map_p_ip    = false
    subnet_tag  = "private-default-sn"
  }
  "private_subnet_1" = {
    az          = "us-east-1d"
    subnet_cidr = "10.0.0.0/26"
    map_p_ip    = false
    subnet_tag  = "private-app-01"
  }
  "private_subnet_2" = {
    az          = "us-east-1a"
    subnet_cidr = "10.0.0.64/26"
    map_p_ip    = false
    subnet_tag  = "private-app-02"
  }
  "private_subnet_3" = {
    az          = "us-east-1d"
    subnet_cidr = "10.0.1.0/26"
    map_p_ip    = false
    subnet_tag  = "private-db-01"
  }
  "private_subnet_4" = {
    az          = "us-east-1a"
    subnet_cidr = "10.0.1.64/26"
    map_p_ip    = false
    subnet_tag  = "private-db-02"
  }
  "private_subnet_5" = {
    az          = "us-east-1a"
    subnet_cidr = "10.0.2.0/25"
    map_p_ip    = false
    subnet_tag  = "private-mgmt-01"
  }
  "private_subnet_6" = {
    az          = "us-east-1d"
    subnet_cidr = "10.0.2.128/25"
    map_p_ip    = false
    subnet_tag  = "private-mgmt-02"
  }
  "public_subnet_1" = {
    az          = "us-east-1d"
    subnet_cidr = "10.0.1.128/26"
    map_p_ip    = true
    subnet_tag  = "public-web-01"
  }
  "public_subnet_2" = {
    az          = "us-east-1a"
    subnet_cidr = "10.0.1.192/26"
    map_p_ip    = true
    subnet_tag  = "public-web-02"
  }
  "public_subnet_3" = {
    az          = "us-east-1b"
    subnet_cidr = "10.0.3.128/26"
    map_p_ip    = true
    subnet_tag  = "public-ext-01"
  }
}

### Gateway & Connectivity Configurations ###
igw_tag_name = "main-internet-gateway"
eip_name     = "nat-gateway-eip"
nat_name     = "main-nat-gateway"

### Routing & Associations Configurations ###

# Public Routing
public_route_table_name   = "public-route-table"
public_subnet_association = ["public_subnet_1", "public_subnet_2", "public_subnet_3"]

# Private Routing
private_route_table_name = "private-route-table"

# Virtual Private Gateway Routes
vgw_routes = {
  "10.10.10.0/24"  = "vgw-00000000000000000"
  "172.16.10.0/24" = "vgw-00000000000000000"
  "172.31.0.0/16"  = "vgw-00000000000000000"
  "10.255.0.0/24"  = "vgw-00000000000000000"
}

private_subnet_association = [
  "private_subnet_1",
  "private_subnet_2",
  "private_subnet_3",
  "private_subnet_4",
  "private_subnet_5",
  "private_subnet_6",
  "private_default"
]

# Application & Peering Routing
app_vpc_route_table_name    = "app-specific-route-table"
app_public_route_table_name = "app-public-route-table"
peering_connection_id       = "pcx-00000000000000000"