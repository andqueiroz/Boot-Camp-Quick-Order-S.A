resource "aws_db_subnet_group" "main" {
  name       = "${var.project_name}-db-group"
  subnet_ids = aws_subnet.private_db[*].id
}

# Gera uma senha aleatória
resource "random_password" "db_password" {
  length           = 16
  special          = false # Removi chars especiais pra evitar bugs em labs simples
}

# Banco de Dados (Sem Secrets Manager para evitar erro de permissão)
resource "aws_db_instance" "default" {
  allocated_storage      = 20
  db_name                = "quickorderdb"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = var.db_user
  password               = random_password.db_password.result # Senha direta
  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.db.id]
  multi_az               = true
  skip_final_snapshot    = true
}