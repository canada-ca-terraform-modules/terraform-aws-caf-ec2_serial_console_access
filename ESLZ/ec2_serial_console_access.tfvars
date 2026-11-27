ec2_serial_console_accesses = {
  ca-central-1 = { # Key is a label; the setting is one per account and Region, so name it after its Region
    enabled = true # true (default) enables serial console access, false disables it

    # region = "ca-central-1" # Optional: Region of the setting. Default: the provider's Region
  }
}
