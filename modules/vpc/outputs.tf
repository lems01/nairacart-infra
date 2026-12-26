output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "Subnets for the load balancer"
  value       = aws_subnet.public[*].id
}

output "app_subnet_ids" {
  description = "Subnets for the servers"
  value       = aws_subnet.app[*].id

  # Servers download packages as they start, so wait until they have a way out.
  depends_on = [aws_route_table.app, aws_route_table_association.app]
}

output "db_subnet_ids" {
  description = "Subnets for the database"
  value       = aws_subnet.db[*].id
}
