variable "hosted_zone_name" {
  type = string
}

variable "domain_name" {
  type = string
}

variable "subject_alternative_names" {
  type    = list(string)
  default = []
}

variable "validation_dns_record_ttl" {
  type    = number
  default = 60
}
