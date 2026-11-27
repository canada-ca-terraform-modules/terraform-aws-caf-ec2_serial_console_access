terraform {
  required_version = ">= 1.9"
}

variable "ec2_serial_console_accesses" {
  description = "Serial console access settings to deploy, keyed by name; at most one per account and Region"
  type        = any
  default     = {}
}

module "ec2_serial_console_access" {
  source   = "github.com/canada-ca-terraform-modules/terraform-aws-caf-ec2_serial_console_access.git?ref=v1.0.0"
  for_each = var.ec2_serial_console_accesses

  ec2_serial_console_access = each.value
}
