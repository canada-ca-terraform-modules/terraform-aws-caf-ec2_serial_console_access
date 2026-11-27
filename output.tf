output "object" {
  description = "Returns the full aws_ec2_serial_console_access resource object"
  value       = aws_ec2_serial_console_access.this
}

output "id" {
  description = "Returns the ID of the setting (the Region it applies to)"
  value       = aws_ec2_serial_console_access.this.id
}

output "enabled" {
  description = "Returns whether serial console access is enabled in the Region"
  value       = aws_ec2_serial_console_access.this.enabled
}

output "region" {
  description = "Returns the Region the setting applies to"
  value       = aws_ec2_serial_console_access.this.region
}
