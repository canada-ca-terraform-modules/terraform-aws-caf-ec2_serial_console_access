## The EC2 serial console access setting of one account and Region. The resource has no name and takes no tags, so the
## module takes neither env nor userDefinedString nor tags. Creating it enables the setting (or disables it with
## enabled = false); destroying it disables the setting, whatever its value was before.
resource "aws_ec2_serial_console_access" "this" {
  enabled = try(var.ec2_serial_console_access.enabled, true)
  region  = try(var.ec2_serial_console_access.region, null)
}
