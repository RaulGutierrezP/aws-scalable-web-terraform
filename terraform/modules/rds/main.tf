# -------------------------
# DB SUBNET GROUP
# -------------------------
resource "aws_db_subnet_group" "this" {
  name       = "db-subnet-group"
  subnet_ids = var.db_subnets

  tags = {
    Name = "db-subnet-group"
  }
}

# -------------------------
# RDS INSTANCE
# -------------------------
resource "aws_db_instance" "this" {
  identifier = "app-db"

  engine         = "mysql"
  engine_version = "8.0"

  instance_class = "db.t3.micro"

  allocated_storage = 20

  username = "admin"
  password = "Password1234!" # luego lo securizamos

  db_subnet_group_name = aws_db_subnet_group.this.name
  vpc_security_group_ids = [var.rds_sg]

  skip_final_snapshot = true

  publicly_accessible = false
}