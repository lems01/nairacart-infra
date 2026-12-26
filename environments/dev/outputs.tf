output "url" {
  description = "Open this in a browser"
  value       = module.web.url
}

output "asg_name" {
  description = "Name of the Auto Scaling group"
  value       = module.web.asg_name
}
