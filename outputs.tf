output "vpc_id" {
  description = "ID da VPC criada"
  value       = aws_vpc.main.id
}

output "web_instance_id" {
  description = "ID da instancia web"
  value       = aws_instance.web.id
}
output "web_public_ip" {
  description = "IP público da instancia web"
  value       = aws_eip.web.public_ip
}
output "web_url" {
  description = "URL para acessar o servidor web"
  value       = "http://${aws_eip.web.public_ip}"
} 