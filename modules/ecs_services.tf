############################################################################################################
############################################################################################################
############################################################################################################
##### ECS Cluster (SERVICES) Resource Block #####

resource "aws_ecs_service" "ecs_service" {

  for_each = {
    for k, v in var.ecs_service :
    "${var.prefix}-${k}" => v
  }
  name            = each.key
  cluster         = aws_ecs_cluster.ecs.id
  #  launch_type     = each.value.launch_type
  desired_count   = each.value.desired_count
  wait_for_steady_state = false
  # Link to the Task Definition using the key provided in variables
  task_definition = "${aws_ecs_task_definition.taskdef[each.value.task_definition_key].family}:${aws_ecs_task_definition.taskdef[each.value.task_definition_key].revision}"
  enable_ecs_managed_tags            = true
  capacity_provider_strategy {
    capacity_provider = "FARGATE"
    weight            = 1
    base              = 0
  }
  network_configuration {
    assign_public_ip = each.value.assign_public_ip
    security_groups = [
      for sg_key in each.value.security_group_keys :
      data.terraform_remote_state.network_layer.outputs.security_group_id[sg_key]
    ]
    # Logic: Iterate through subnet_keys (e.g., ["public_1", "public_2"])
    # and fetch the corresponding IDs from your remote state outputs.
    subnets = [
      for key in each.value.subnet_keys :
      lookup(
        merge(
          data.terraform_remote_state.network_layer.outputs.public_subnet_ids,
          data.terraform_remote_state.network_layer.outputs.private_subnet_ids
        ),
        key
      )
    ]
  }
  dynamic "load_balancer" {
    for_each = each.value.target_group_key != null ? [1] : []

    content {
      target_group_arn = aws_lb_target_group.ecs_tg[each.value.target_group_key].arn
      container_name   = each.value.container_name
      container_port   = each.value.container_port
    }
  }

  deployment_circuit_breaker {
    enable   = true
    rollback = true
  }

  force_new_deployment = true

  deployment_configuration {
    bake_time_in_minutes = "0"
    strategy             = "ROLLING"
  }
}
