############################################################################################################
############################################################################################################
############################################################################################################
##### LOAD BALANCER (LISTENER) Resource Block#####

resource "aws_lb_listener" "demo_ecs_listener" {
  for_each          = var.listener_config
  load_balancer_arn = aws_lb.ecs_demo_cluster_lb[each.value.attach_loadbalancer].arn
  port              = each.value.port
  protocol          = each.value.protocol
  ssl_policy      = each.value.protocol == "HTTPS" ? each.value.ssl_policy : null

  # Certificate logic: Use the data block ARN if protocol is HTTPS
  certificate_arn = each.value.protocol == "HTTPS" ? data.aws_acm_certificate.certs[each.value.certificate_key].arn : null
  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.demo_ecs_tg[each.value.target_group_key].arn
    forward {
      target_group {
        arn    = aws_lb_target_group.demo_ecs_tg[each.value.target_group_key].arn
        weight = 1
      }
     stickiness {
        duration = 3600
        enabled  = false
      }
    }
  }
}




