output "db_endpoint" {
  description = "The database endpoint"
  value       = aws_db_instance.app_database.endpoint
}

output "db_connection_string" {
  description = "Database connection string for the application"
  value       = "jdbc:postgresql://${aws_db_instance.app_database.endpoint}:${aws_db_instance.app_database.port}/${aws_db_instance.app_database.name}?user=${aws_db_instance.app_database.username}&password=${var.db_password}"
}

output "db_username" {
  description = "Database username"
  value       = aws_db_instance.app_database.username
}

output "db_name" {
  description = "Database name"
  value       = aws_db_instance.app_database.name
}
