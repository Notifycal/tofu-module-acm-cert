
variable "domain_name" {
  type = string
}

variable "subject_alternative_names" {
  type    = list(string)
  default = []
}

variable "create_dns_validation_records" {
  type        = bool
  description = "Set to false if you want to handle the certificate validation records out of AWS (ie: Cloudflare)"
}

# the following variables are for when `create_dns_validation_records` is true (AWS handles DNS records for the validation)

variable "hosted_zone_name" {
  type    = string
  default = null
}

variable "validation_dns_record_ttl" {
  type    = number
  default = 60
}
