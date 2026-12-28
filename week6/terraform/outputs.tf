output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.main.id
}

output "web_public_ip" {
  description = "Public address of the web server"
  value       = aws_instance.web.public_ip
}

output "web_url" {
  description = "Open this in a browser"
  value       = "http://${aws_instance.web.public_ip}"
}

output "ecr_repository_url" {
  description = "Where to push the application image"
  value       = aws_ecr_repository.app.repository_url
}
