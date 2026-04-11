############################################################################################################
############################################################################################################
############################################################################################################
##### LOAD BALANCER (TARGET GROUP) Resource Block #####

resource "aws_lb_target_group" "ecs_tg" {
  for_each = {
    for k, v in var.target_group_config:
    "${var.prefix}-${k}" => v
  }
  name        = each.key # Uses the map key as the TG name
  port        = each.value.port
  protocol    = each.value.protocol
  target_type = each.value.target_type
  vpc_id      = data.terraform_remote_state.network_layer.outputs.vpc_id
  deregistration_delay = each.value.deregistration_delay

  #Enable if needed stickiness
  stickiness {
    enabled = each.value.stickiness
    type    = "lb_cookie"
  }

  health_check {
    path                = each.value.health_path
    interval            = each.value.targetgroup_internal
    timeout             = each.value.timeout
    healthy_threshold   = each.value.healthy_threshold
    unhealthy_threshold = each.value.unhealthy_threshold
    port                = each.value.health_check_port
  }
}


