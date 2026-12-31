locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform-HCP"
  }
}

# Generate a unique human-readable identifier for each service using for_each
resource "random_pet" "service_name" {
  for_each = var.services

  prefix    = "${local.name_prefix}-${each.key}"
  length    = 2
  separator = "-"

  lifecycle {
    precondition {
      condition     = length(each.key) <= 15
      error_message = "Each service name cannot exceed 15 characters."
    }
  }
}

# Generate a secure password for each service (marked as sensitive in outputs)
resource "random_password" "service_secret" {
  for_each = var.services

  length           = var.password_length
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

# Exercise 1: Services configured using a map of objects
resource "random_pet" "app_id" {
  for_each = var.app_services

  prefix = "${var.environment}-${each.key}"
  length = each.value.pet_prefix_words
}

resource "random_password" "app_token" {
  for_each = var.app_services

  length  = each.value.password_length
  special = each.value.include_special
}