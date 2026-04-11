############################################################################################################
############################################################################################################
############################################################################################################
##### ECS Cluster Resource Block #####


resource "aws_ecs_cluster" "ecs" {
  name     = var.ecs_cluster_name
 # tags     = {
 #   Name = var.ecs_cluster_name
 # }
  configuration {
    execute_command_configuration {
      kms_key_id = null
      logging    = "DEFAULT"
    }
  }
  service_connect_defaults {
     namespace = values(aws_service_discovery_http_namespace.namespaces)[0].arn
  }
  setting {
    name  = "containerInsights"
    value = "enhanced"
  }
}


###namespace###

resource "aws_service_discovery_http_namespace" "namespaces" {
  for_each    = var.namespaces
  name        = each.value
  tags = {
    AmazonECSManaged = "true"
  }
}


