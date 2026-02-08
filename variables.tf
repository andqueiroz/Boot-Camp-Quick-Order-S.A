variable "aws_region" {
  description = "Região obrigatória para laboratórios AWS Academy"
  default     = "us-east-1" # <--- MUDADO PARA US-EAST-1
}

variable "project_name" {
  description = "Nome do projeto"
  default     = "quick-order-sa"
}

variable "vpc_cidr" {
  description = "Bloco IP da VPC"
  default     = "10.0.0.0/16"
}

variable "db_user" {
  description = "Usuário do banco"
  default     = "admin"
}