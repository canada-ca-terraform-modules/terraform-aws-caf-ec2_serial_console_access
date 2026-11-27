# Changelog

All notable changes to this module are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
This file must be updated as part of every change to this module.

## [Unreleased]

### Added

- Initial release: the `aws_ec2_serial_console_access` setting of one account and Region, declared with a single
  `ec2_serial_console_access = each.value`. `enabled` defaults to `true`; `region` is optional.
- The resource has no name and no tags, so the module takes no `env`, `userDefinedString` or `tags`.
- Outputs `id`, `enabled`, `region` and `object`.
