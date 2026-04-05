resource "aws_subnet" "main_subnet" {
  for_each = var.subnet_config
  availability_zone                              = each.value.az
  cidr_block                                     = each.value.subnet_cidr
  map_public_ip_on_launch                        = each.value.map_p_ip
  tags                                           = {
    "Name" = each.value.subnet_tag
   #(each.value.eks_tag) = "1"  *** USE this line only for EKS ***
  }
  vpc_id                                         = aws_vpc.main_vpc
}

###variable###

variable "subnet_config" {
  description = "A map of subnet configurations"
  type = map(object({
    az = string
    subnet_cidr = string
    map_p_ip = bool
    subnet_tag = string
   # eks_tag = string
  }))
}

