resource "aws_security_group" "Private_SG1" {
  name        = var.private_sg_name
  description = "Private Security Group-1"
  vpc_id      = aws_vpc.main_vpc

  # We leave ingress/egress empty here so Terraform doesn't try to manage them.
#  lifecycle {
#    ignore_changes = [
#      ingress,
#      egress,
#    ]
#  }

  # Dynamic Ingress for specific ports
  dynamic "ingress" {
    for_each = var.ingress_rules
    content {
      from_port   = ingress.value.from_port
      to_port     = ingress.value.to_port
      protocol    = ingress.value.protocol
      cidr_blocks = ingress.value.cidr_blocks
      description = ingress.value.description
    }
  }
  dynamic "egress" {
    for_each = var.egress_rules
    content {
      from_port   = egress.value.from_port
      to_port     = egress.value.to_port
      protocol    = egress.value.protocol
      cidr_blocks = egress.value.cidr_blocks
      description = egress.value.description
    }
  }

  # Standard Egress (Allow all outbound)
  #egress {
  #  from_port   = 0
  # to_port     = 0
  #  protocol    = "-1"
  #  cidr_blocks = ["0.0.0.0/0"]
  #}

  tags = {
    Name = var.private_sg_name
  }
}

###variables###

variable "private_sg_name" {description = "provide the Security Group Name"}

variable "ingress_rules" {
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
    description = string
  }))
}

variable "egress_rules" {
  type = list(object({
    from_port   = number
    to_port     = number
    protocol    = string
    cidr_blocks = list(string)
    description = string
  }))
}