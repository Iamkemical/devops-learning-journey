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

output "app_url" {
  description = "Open this in a browser"
  value       = "http://${aws_lb.main.dns_name}"
}

output "cluster_name" {
  description = "ECS cluster, used by the AWS CLI commands"
  value       = aws_ecs_cluster.main.name
}

output "db_identifier" {
  description = "RDS instance, used for the backup"
  value       = aws_db_instance.main.identifier
}

output "log_group" {
  description = "CloudWatch log group of the app"
  value       = aws_cloudwatch_log_group.app.name
}
