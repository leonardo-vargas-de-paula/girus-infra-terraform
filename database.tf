# Grupo de parâmetros para o RDS 
resource "aws_db_parameter_group" "mysql" {
  name   = "mysql-parameters"
  family = "mysql8.0"
  parameter {
    name  = "character_set_server"
    value = "utf8"
  }
  parameter {
    name  = "character_set_client"
    value = "utf8"
  }
}


# Grupo de subnet para o RDS 
resource "aws_db_subnet_group" "mysql" {
  name       = "mysql-subnet-group"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
  tags       = { Name = "MySQL DB subnet group" }
}

# Instância RDS 
resource "aws_db_instance" "mysql" {
  allocated_storage      = 10
  db_name                = "applicationdb"
  engine                 = "mysql"
  engine_version         = "8.0"
  instance_class         = "db.t3.micro"
  username               = "admin"
  password               = "senha12345"
  parameter_group_name   = aws_db_parameter_group.mysql.name
  db_subnet_group_name   = aws_db_subnet_group.mysql.name
  vpc_security_group_ids = [aws_security_group.db.id]
  skip_final_snapshot    = true
  multi_az               = false
  tags                   = { Name = "mysql-instance" }
} 