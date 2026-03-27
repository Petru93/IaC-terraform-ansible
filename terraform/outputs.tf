output "web_public_ip" {
  description = "Public IP of the Nginx web server"
  value       = aws_instance.web.public_ip
}

output "app_public_ip" {
  description = "Public IP of the Flask app server"
  value       = aws_instance.app.public_ip
}

output "db_public_ip" {
  description = "Public IP of the PostgreSQL DB server"
  value       = aws_instance.db.public_ip
}