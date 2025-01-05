data "aws_route53_zone" "target_hz" {
  count = var.create_dns_validation_records ? 1 : 0
  name  = var.hosted_zone_name
}

resource "aws_acm_certificate" "this" {
  provider = aws.acm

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
  provider = aws.acm

  count = var.create_dns_validation_records ? 1 : 0

  certificate_arn         = aws_acm_certificate.this.arn
  validation_record_fqdns = [for record in aws_route53_record.this : record.fqdn]
}
