output "landing_page_url" {
  description = "Acesse o Boot Camp Quick Order S.A aqui:"
  value       = "http://${aws_lb.main.dns_name}"
}

output "db_password" {
  description = "Senha do Banco (Cuidado: Exibida aqui pois não usamos Secrets Manager)"
  value       = random_password.db_password.result
  sensitive   = true
}