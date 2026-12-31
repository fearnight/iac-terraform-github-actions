variable "environment" {
  type        = string
  description = "Deployment environment (dev, stg, or prd)"
  default     = "dev"

  validation {
    condition     = contains(["dev", "stg", "prd"], var.environment)
    error_message = "Environment must be one of: dev, stg, or prd."
  }
}

variable "project_name" {
  type        = string
  description = "Base name for the project (lowercase letters, numbers, and hyphens only)"
  default     = "portfolio-iac"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "Project name can only contain lowercase letters, numbers, and hyphens."
  }
}

variable "services" {
  type        = set(string)
  description = "List of sample services to generate unique identifiers using for_each"
  default     = ["api", "worker", "frontend"]

  validation {
    condition     = length(var.services) > 0 && length(var.services) <= 10
    error_message = "You must specify between 1 and 10 services."
  }
}

variable "password_length" {
  type        = number
  description = "Length of generated passwords"
  default     = 16

  validation {
    condition     = var.password_length >= 12 && var.password_length <= 64
    error_message = "For security, password length must be between 12 and 64 characters."
  }
}

variable "app_services" {
  description = "Map of services with individual configuration"
  type = map(object({
    password_length  = number
    include_special  = bool
    pet_prefix_words = number
  }))

  default = {
    api = {
      password_length  = 24
      include_special  = true
      pet_prefix_words = 2
    }
    frontend = {
      password_length  = 16
      include_special  = false
      pet_prefix_words = 1
    }
    worker = {
      password_length  = 32
      include_special  = true
      pet_prefix_words = 3
    }
  }
}