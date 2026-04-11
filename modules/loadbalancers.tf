############################################################################################################
############################################################################################################
############################################################################################################
##### LOAD BALANCER Resource Block #####

resource "aws_lb" "ecs_cluster_lb" {
  for_each = {
    for k, v in var.ecs_load_balancers:
    "${var.prefix}-${k}" => v
  }

  name               = each.key
  internal           = each.value.internal
  load_balancer_type = each.value.loadbalancer_type
  #security_groups = [data.terraform_remote_state.network.outputs.security_group_id]
  security_groups = [
   for key in each.value.security_group :
          data.terraform_remote_state.network_layer.outputs.security_group_id[key]
  ]

  subnets =[
    for key in each.value.loadbalancer_subnets :
          try(
            data.terraform_remote_state.network_layer.outputs.private_subnet_ids[key],
            data.terraform_remote_state.network_layer.outputs.public_subnet_ids[key]
          )]

  tags = each.value.loadbalancer_tag != null ? {
    Name = each.value.loadbalancer_tag
  } : {}
}



