############################################################################################################
############################################################################################################
############################################################################################################
##### ECS Cluster (TASK DEFINITION) Resource Block #####

resource "aws_ecs_task_definition" "taskdef" {

  for_each = {
    for k, v in var.ecs_tasks :
    "${var.prefix}_${k}" => v
  }

  family                   = each.key
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = each.value.cpu
  memory                   = each.value.memory
  execution_role_arn       = data.aws_iam_role.ecs_execution_role.arn
  task_role_arn            = each.value.task_role_arn != null ? each.value.task_role_arn : null
  skip_destroy = true 

  container_definitions = jsonencode([
    {
      name             = "${each.key}_container"
  #    image            = "${data.aws_ecr_repository.service_repos[each.value.image].repository_url}:latest"
      image     = "${aws_ecr_repository.service_repos[each.value.image].repository_url}:latest"
      essential        = true
      # This pulls the list from your tfvars (empty or populated)
      mountPoints = [
        for mp in lookup(each.value, "mount_points", []) : {
          containerPath = mp.containerPath
          readOnly      = false
          sourceVolume  = each.value.efs_file_system_id
        }
      ]
      # mountPoints      = each.value.mount_points

      environment      = [for k, v in each.value.env_vars : { name = k, value = v }]
      environmentFiles = []
      portMappings     = [
        for port in each.value.port_mappings : {
          containerPort = port.container_port
          hostPort      = port.host_port
          name = coalesce(
            port.name,
            "${each.key}_port_${port.container_port}"
          )
          protocol      = port.protocol
          appProtocol   = port.appProtocol
        }
      ]
      systemControls = []
      ulimits        = []
      volumesFrom    = []
      logConfiguration = {
        logDriver = "awslogs"
        # Logic: If use_advanced_logs is true, merge the extra options into the base map
        options = merge(
          {
            "awslogs-create-group"  = "true"
            "awslogs-group"         = "/ecs/${each.key}"
            "awslogs-region"        = "us-east-1"
            "awslogs-stream-prefix" = "ecs"
          },
            each.value.use_advanced_logs ? {
            "mode"            = "non-blocking"
            "max-buffer-size" = "25m"
          } : {}
        )
        secretOptions = []
      }
    }
  ])

  # DYNAMIC VOLUME: Only creates a volume if efs_file_system_id is provided
  dynamic "volume" {
    for_each = length(lookup(each.value, "mount_points", [])) > 0 && each.value.efs_file_system_id != null ? [1] : []
    content {
      name = each.value.efs_file_system_id
      efs_volume_configuration {
        file_system_id     = data.aws_efs_file_system.efs_lookup[each.value.efs_file_system_id].file_system_id
        root_directory     = "/"
        transit_encryption = each.value.efs_access_point_id != null ? "ENABLED" : null
        dynamic "authorization_config" {
          for_each = each.value.efs_access_point_id != null ? [1] : []
          content {
            access_point_id = each.value.efs_access_point_id
            iam             = "ENABLED"
          }
        }
      }
    }
  }

  runtime_platform {
    cpu_architecture        = "X86_64"
    operating_system_family = "LINUX"
  }
}

### Cloudwatch logs ###

#resource "aws_cloudwatch_log_group" "ecs_log_group" {
#  for_each          = var.ecs_tasks
#  name              = "/ecs/${each.key}"
#  retention_in_days = 7 # Automatically cleans up old logs to save money
#}







