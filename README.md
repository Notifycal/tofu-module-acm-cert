# tofu-module-acm-cert

TF module to setup AWS ACM Certificates (AWS' Let's Encrypt of sorts).

## Upgrading this from the template repository.

Run the following commands in the templated repo:

1. Add the template repo as the `template` remote: 
```
git remote add template git@github.com:Notifycal/template-tofu-module.git
```

2. Fetch changes from all remotes
```
git fetch --all
```

3. Merge branch from `template` remote into existing remote
```
git merge template/[branch to merge] --allow-unrelated-histories
```

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.6 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | >= 5.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_aws"></a> [aws](#provider\_aws) | 5.83.1 |

## Resources

| Name | Type |
|------|------|
| [aws_acm_certificate.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate) | resource |
| [aws_acm_certificate_validation.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/acm_certificate_validation) | resource |
| [aws_route53_record.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/route53_record) | resource |
| [aws_route53_zone.target_hz](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/data-sources/route53_zone) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_create_dns_validation_records"></a> [create\_dns\_validation\_records](#input\_create\_dns\_validation\_records) | Set to false if you want to handle the certificate validation records out of AWS (ie: Cloudflare) | `bool` | n/a | yes |
| <a name="input_domain_name"></a> [domain\_name](#input\_domain\_name) | n/a | `string` | n/a | yes |
| <a name="input_hosted_zone_name"></a> [hosted\_zone\_name](#input\_hosted\_zone\_name) | n/a | `string` | `null` | no |
| <a name="input_subject_alternative_names"></a> [subject\_alternative\_names](#input\_subject\_alternative\_names) | n/a | `list(string)` | `[]` | no |
| <a name="input_validation_dns_record_ttl"></a> [validation\_dns\_record\_ttl](#input\_validation\_dns\_record\_ttl) | n/a | `number` | `60` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_acm_certificate_arn"></a> [acm\_certificate\_arn](#output\_acm\_certificate\_arn) | n/a |
| <a name="output_certificate_validation_dns_records"></a> [certificate\_validation\_dns\_records](#output\_certificate\_validation\_dns\_records) | Useful for validating the Certificate through DNS outside of AWS |
<!-- END_TF_DOCS -->
