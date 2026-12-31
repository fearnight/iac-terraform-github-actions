output "environment_banner" {
  description = "Human-readable deployment summary"
  value       = format("Project %s deployed in %s environment", upper(var.project_name), upper(var.environment))
}

output "service_identifiers" {
  description = "Map of unique identifiers generated for each service"
  value = {
    for k, v in random_pet.service_name : k => v.id
  }
}

output "service_secrets" {
  description = "Generated passwords for each service (marked as sensitive)"
  value = {
    for k, v in random_password.service_secret : k => v.result
  }
  sensitive = true
}

output "app_summary" {
  description = "Summary of generated IDs and password lengths per service"
  value = {
    for name, cfg in var.app_services : name => {
      id              = random_pet.app_id[name].id
      password_length = cfg.password_length
    }
  }
}