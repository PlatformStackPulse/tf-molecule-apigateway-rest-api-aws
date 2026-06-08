output "enabled" {
  description = "Whether the module is enabled"
  value       = local.enabled
}

output "rest_api_id" {
  description = "ID of the REST API"
  value       = module.rest_api.id
}

output "execution_arn" {
  description = "Execution ARN of the REST API"
  value       = module.rest_api.execution_arn
}

output "invoke_url" {
  description = "Invoke URL of the stage"
  value       = module.stage.invoke_url
}

output "stage_arn" {
  description = "ARN of the stage"
  value       = module.stage.arn
}

output "root_resource_id" {
  description = "Root resource ID of the REST API"
  value       = module.rest_api.root_resource_id
}
