resource "aws_route53_record" "this" {
  for_each = var.create_dns_validation_records ? {
    for dvo in aws_acm_certificate.this.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  } : {}
  zone_id         = data.aws_route53_zone.target_hz[0].zone_id
  ttl             = var.validation_dns_record_ttl
  allow_overwrite = true
  name            = each.value.name
  type            = each.value.type
  records         = [each.value.record]
}
