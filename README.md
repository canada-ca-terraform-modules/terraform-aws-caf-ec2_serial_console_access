# terraform-aws-caf-ec2_serial_console_access

CAF-compliant Terraform module for the EC2 serial console access setting of one account and Region. Supports the `aws_ec2_serial_console_access` resource of aws provider `~> 6.68`.

The setting is not a named object and takes no tags, so the module has no `env`, `userDefinedString` or `tags` input and derives no name. The naming suffix list (`Documentation/Standards/AWS-Naming-and-Tagging-Suffixes.md`) has no row for it.

## Usage

### ESLZ module block (`ESLZ/ec2_serial_console_access.tf`)

```hcl
module "ec2_serial_console_access" {
  source   = "github.com/canada-ca-terraform-modules/terraform-aws-caf-ec2_serial_console_access.git?ref=v1.0.0"
  for_each = var.ec2_serial_console_accesses

  ec2_serial_console_access = each.value
}
```

Config is a map, but the setting exists once per account and Region: two entries for the same Region fight over it. See [`ESLZ/ec2_serial_console_access.tfvars`](ESLZ/ec2_serial_console_access.tfvars) for the `ec2_serial_console_access` object.

Creating the resource calls `EnableSerialConsoleAccess` (`DisableSerialConsoleAccess` with `enabled = false`) without reading the current value first, so it applies over a setting that is already on without an import. Destroying it disables the setting, whatever its value was before.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 6.68 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.71.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_ec2_serial_console_access.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/ec2_serial_console_access) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_ec2_serial_console_access"></a> [ec2\_serial\_console\_access](#input\_ec2\_serial\_console\_access) | (Required) Object describing the setting (see TFVars Parameters in the README). The empty object enables serial console access in the provider's Region. | `any` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_enabled"></a> [enabled](#output\_enabled) | Returns whether serial console access is enabled in the Region |
| <a name="output_id"></a> [id](#output\_id) | Returns the ID of the setting (the Region it applies to) |
| <a name="output_object"></a> [object](#output\_object) | Returns the full aws\_ec2\_serial\_console\_access resource object |
| <a name="output_region"></a> [region](#output\_region) | Returns the Region the setting applies to |
<!-- END_TF_DOCS -->

## TFVars Parameters

Every key of the `ec2_serial_console_access` object.

| Parameter | Type | Default | Description |
| --------- | ---- | ------- | ----------- |
| `enabled` | bool | `true` | `true` enables serial console access, `false` disables it. |
| `region` | string | provider region | Region of the setting. |

## Scope

The module covers `aws_ec2_serial_console_access`, the only resource with that prefix in the provider schema.

The serial console also needs an IAM policy that allows `ec2-instance-connect:SendSerialConsoleSSHPublicKey`; it is not part of this module.
