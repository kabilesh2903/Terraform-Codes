###########################################################################################################
#### Gitlab Access token for the Network Layer ####

variable "gitlab_access_token" {
  description = "GitLab Personal Access Token to read remote state"
  type        = string
  sensitive   = true
}

###########################################################################################################
#### Prefix ####

variable "prefix" {
  description = "Prefix for all ECS resources"
  type        = string
}

###########################################################################################################
#### Load Balancer ####

variable "ecs_load_balancers" {
  description = "Dynamic configuration for multiple load balancer"

  type = map(object({
    loadbalancer_tag     = optional(string)
    internal             = optional(bool)
    loadbalancer_type    = optional(string)
    security_group       = optional(list(string))
    loadbalancer_subnets = optional(list(string))
  }))
}

###########################################################################################################
#### Target Group ####

variable "target_group_config" {
  description = "Dynamic configuration for multiple Target Groups"
  type = map(object({
    port                   = number
    protocol               = optional(string)
    target_type            = optional(string)
    stickiness             = optional(bool)
    health_path            = string
    targetgroup_internal   = optional(number)
    timeout                = optional(number)
    healthy_threshold      = optional(number, 5)
    unhealthy_threshold    =  optional(number, 2)
    deregistration_delay   = optional(number)
    health_check_port      = optional(string, "traffic-port")
  }))
}


###########################################################################################################
#### Listener ####

variable "listener_config" {
  description = "demo_ecs_all_load_balancer_listeners"
  type = map(object({
    port                = optional(number)
    protocol            = optional(string)
    attach_loadbalancer = optional(string)
    ssl_policy          = optional(string, null)
    certificate_key     = optional(string, null)
    target_group_key    = optional(string) # This matches the key in your target_group_config
  }))
}

###########################################################################################################
#### ECS Cluster ####

variable "ecs_cluster_name" {type = string}

###########################################################################################################
#### ECS Cluster's Namespace ####

variable "namespaces" { type    = set(string)}

###########################################################################################################
#### Task Definition ####


variable "ecs_tasks" {
  type = map(object({
    cpu              = string
    memory           = string
    env_vars         = optional(map(string), {})
    image            =  optional(string)
    use_common_env   = optional(bool)
    port_mappings    = list(object({
      container_port = number
      host_port      = number
      protocol       = string
      appProtocol    = string
      name           = optional(string)   # ✅ ADD THIS
    }))

    efs_access_point_id = optional(string)
    task_role_arn       = optional(string)

    # Marking these as optional so they don't break "api"
    efs_file_system_id  = optional(string)
    use_advanced_logs   = optional(bool, false)
    mount_points        = optional(list(object({ containerPath = string })), [])
  }))
}



###########################################################################################################
#### ECS service ####


variable "ecs_service" {
  type = map(object({
    desired_count       = optional(number)
    # launch_type       = string
    task_definition_key = optional(string) # To link to the correct taskdef map key
    target_group_key    = optional(string)
    container_name      = optional(string)
    container_port      = optional(number)
    assign_public_ip    = optional(bool)
    security_group_keys = optional(list(string)) # New required field
    subnet_keys         = optional(list(string))  # Allows picking specific subnets like ["pub_1", "pub_2"]
  }))
}
