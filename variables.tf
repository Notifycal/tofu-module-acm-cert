
variable "domain_name" {
  type = string
}

variable "subject_alternative_names" {
  type    = list(string)
  default = []
}

variable "dns_validation_config" {
  type = object({
    vendor = string
    aws = optional(object({
      hosted_zone_name = string
      ttl              = optional(number, 60)
    }))
    cloudflare = optional(object({
      zone_id = string
      proxied = optional(bool, false)
    }))
  })
  description = "DNS validation configuration with vendor-specific settings"
  
  validation {
    condition = contains(["aws", "cloudflare", "external"], var.dns_validation_config.vendor)
    error_message = "vendor must be one of: aws, cloudflare, external"
  }
  
  validation {
    condition = var.dns_validation_config.vendor != "aws" || var.dns_validation_config.aws != null
    error_message = "aws configuration is required when vendor is 'aws'"
  }
  
  validation {
    condition = var.dns_validation_config.vendor != "cloudflare" || var.dns_validation_config.cloudflare != null
    error_message = "cloudflare configuration is required when vendor is 'cloudflare'"
  }
}
