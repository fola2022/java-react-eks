output "db_endpoint" {
  description = "The database endpoint"
  value       = aws_db_instance.app_database.endpoint
}

output "db_connection_string" {
  value = "jdbc:postgresql://${aws_db_instance.app_database.endpoint}:5432/${aws_db_instance.app_database.db_name}?user=${aws_db_instance.app_database.username}&password=${var.db_password}"
  description = "Connection string for the database"
}

output "db_name" {
  value       = aws_db_instance.app_database.db_name
  description = "The name of the database"
}

output "db_username" {
  description = "The database username"
  value       = aws_db_instance.app_database.username
}
