output "url" {
  description = "Address of the load balancer"
  value       = "http://${aws_lb.main.dns_name}"
}

output "asg_name" {
  description = "Name of the Auto Scaling group"
  value       = aws_autoscaling_group.app.name
}

output "app_security_group_id" {
  description = "Firewall of the servers, so the database can allow them in"
  value       = aws_security_group.app.id
}
