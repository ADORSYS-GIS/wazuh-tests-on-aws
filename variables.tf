variable "machines" {
  type = map(object({
    ami_id = string,
    ingress_rules = optional(map(object({
      cidr_ipv4                    = optional(string)
      cidr_ipv6                    = optional(string)
      description                  = optional(string)
      from_port                    = optional(number)
      ip_protocol                  = optional(string, "tcp")
      prefix_list_id               = optional(string)
      referenced_security_group_id = optional(string)
      tags                         = optional(map(string), {})
      to_port                      = optional(number)
    })))
  }))

  # Optional: validate AMI format
  validation {
    condition = alltrue([
      for m in var.machines : can(regex("^ami-[0-9a-f]{8,}$", m.ami_id))
    ])
    error_message = "Each ami_id must look like ami-xxxxxxxx (hex)."
  }
}

variable "name" {
  description = "The name of the test cluster"
  type        = string
  default     = "wazuh"
}

variable "region" {
  description = "The AWS region to deploy resources to"
  type        = string
  default     = "eu-central-1"
}

variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
  default     = "123.45.0.0/16"
}
