output "eventbridge_bus_arn" {
  description = "The EventBridge Bus ARN"
  value       = module.eventbridge.eventbridge_bus_arn
}

output "eventbridge_global_endpoint_arns" {
  description = "The EventBridge Global Endpoint ARNs created"
  value       = module.eventbridge.eventbridge_global_endpoint_arns
}

output "eventbridge_global_endpoint_urls" {
  description = "The EventBridge Global Endpoint URLs created"
  value       = module.eventbridge.eventbridge_global_endpoint_urls
}

output "tags" {
  description = "A mapping of tags to assign to the resource."
  value       = module.eventbridge.tags
}
