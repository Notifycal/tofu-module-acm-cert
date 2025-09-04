output "acm_certificate_arn" {
  value = aws_acm_certificate.this.arn
}

output "certificate_validation_dns_records" {
  description = "DNS validation records for external management. Empty when validation is handled internally."
  value = var.dns_validation_config.vendor == "external" ? {
    for dvo in aws_acm_certificate.this.domain_validation_options : dvo.domain_name => {
      name   = dvo.resource_record_name
      record = dvo.resource_record_value
      type   = dvo.resource_record_type
    }
  } : {}
}

