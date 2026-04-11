data "terraform_remote_state" "network_layer" {
  backend = "http"

  config = {
    address  = "https://gitlab.com/api/v4/projects/terraform/state/networklayer_statefile"
    username = "kabilesh"
    # It is best practice to pass this as a variable or TF_VAR_remote_state_password
    password = var.gitlab_access_token
  }
}

####

##### data block for ACM certificate ####

data "aws_acm_certificate" "certs" {
  for_each = toset([
    for s in var.listener_config : s.certificate_key if s.certificate_key != null
  ])
  domain      = each.value
  statuses    = ["ISSUED"]
  most_recent = true
}



### Task executionrole ###

data "aws_iam_role" "ecs_execution_role" {
  name = "ecsTaskExecutionRole"
}

### EFS ###

data "aws_efs_file_system" "efs_lookup" {
  for_each = toset([
    for v in var.ecs_tasks :
    v.efs_file_system_id
    if v.efs_file_system_id != null
  ])

  tags = {
    Name = each.key
  }
}

### ECR Repo ###

resource "aws_ecr_repository" "service_repos" {
  # Use a set of unique image names to avoid duplicate resource errors
  for_each = toset([for k, v in var.ecs_tasks : coalesce(v.image, "${var.prefix}-${k}")])

  name                 = each.key
  image_tag_mutability = "MUTABLE"

  image_scanning_configuration {
    scan_on_push = false
  }

  # Optional: Standard encryption
  encryption_configuration {
    encryption_type = "AES256"
  }
}

