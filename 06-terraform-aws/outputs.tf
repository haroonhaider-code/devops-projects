# Useful values after terraform apply.
output "instance_public_ip" {
  description = "Public IP of the web instance"
  value       = aws_instance.web.public_ip
}

output "instance_public_dns" {
  description = "Public DNS name of the web instance"
  value       = aws_instance.web.public_dns
}

output "web_url" {
  description = "URL of the Nginx site"
  value       = "http://${aws_instance.web.public_dns}"
}

output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}
