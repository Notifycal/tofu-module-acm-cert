resource "aws_route53_record" "dns_validate" {
  for_each = var.dns_validation_config.vendor == "aws" ? {
    for dvo in aws_acm_certificate.this.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  } : {}
  zone_id         = data.aws_route53_zone.target_hz[0].zone_id
  ttl             = var.dns_validation_config.ttl
  allow_overwrite = true
  name            = each.value.name
  type            = each.value.type
  records         = [each.value.record]
}

resource "cloudflare_dns_record" "dns_validate" {
  for_each = var.dns_validation_config.vendor == "cloudflare" ? {
    for dvo in aws_acm_certificate.this.domain_validation_options : dvo.domain_name => {
      # AWS appends a trailing dot, that causes changes for every plan/apply in Cloudflare
      name   = replace(dvo.resource_record_name, "/\\.$/", "")
      record = replace(dvo.resource_record_value, "/\\.$/", "")
      type   = dvo.resource_record_type
    }
  } : {}

  zone_id = var.dns_validation_config.cloudflare.zone_id
  ttl     = var.dns_validation_config.ttl
  name    = each.value.name
  content = each.value.record
  type    = each.value.type
  proxied = var.dns_validation_config.cloudflare.proxied
}
