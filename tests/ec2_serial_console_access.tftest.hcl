mock_provider "aws" {}

variables {
  ec2_serial_console_access = {}
}

run "enabled_by_default" {
  command = plan

  assert {
    condition     = aws_ec2_serial_console_access.this.enabled == true
    error_message = "enabled must default to true"
  }
}

run "enabled_false_disables_the_setting" {
  command = plan

  variables {
    ec2_serial_console_access = { enabled = false }
  }

  assert {
    condition     = aws_ec2_serial_console_access.this.enabled == false
    error_message = "enabled = false must be passed through"
  }
}

run "region_is_passed_through" {
  command = plan

  variables {
    ec2_serial_console_access = { enabled = true, region = "ca-west-1" }
  }

  assert {
    condition     = aws_ec2_serial_console_access.this.region == "ca-west-1" && aws_ec2_serial_console_access.this.enabled == true
    error_message = "region must be passed through"
  }
}
