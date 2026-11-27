variable "ec2_serial_console_access" {
  description = "(Required) Object describing the setting (see TFVars Parameters in the README). The empty object enables serial console access in the provider's Region."
  type        = any
  default     = {}
}
