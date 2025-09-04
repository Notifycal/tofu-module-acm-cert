data "aws_route53_zone" "target_hz" {
  count = var.dns_validation_config.vendor == "aws" ? 1 : 0
  name  = var.dns_validation_config.aws.hosted_zone_name
}

resource "aws_acm_certificate" "this" {
  domain_name               = var.domain_name
  subject_alternative_names = var.subject_alternative_names

  validation_method = "DNS"

  # options {
  #   certificate_transparency_logging_preference = var.certificate_transparency_logging_preference ? "ENABLED" : "DISABLED"
  # }

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "this" {
  count = var.dns_validation_config.vendor == "aws" ? 1 : 0

  certificate_arn         = aws_acm_certificate.this.arn
  validation_record_fqdns = [for record in aws_route53_record.dns_validate : record.fqdn]
}
