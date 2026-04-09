# ============================================================
# OmniCart RDS Module - PostgreSQL, Multi-AZ, Encrypted
# ============================================================
variable "env"                {}
variable "vpc_id"             {}
variable "private_subnet_ids" { type = list(string) }
variable "kms_key_id"         {}

resource "aws_db_subnet_group" "main" {
  name       = "omnicart-${var.env}-db-subnet-group"
  subnet_ids = var.private_subnet_ids
}

resource "aws_security_group" "rds" {
  name   = "omnicart-${var.env}-rds-sg"
  vpc_id = var.vpc_id
  ingress { from_port = 5432; to_port = 5432; protocol = "tcp"; cidr_blocks = ["10.0.0.0/16"] }
  egress  { from_port = 0;    to_port = 0;    protocol = "-1";  cidr_blocks = ["0.0.0.0/0"] }
}

resource "aws_db_instance" "main" {
  identifier              = "omnicart-${var.env}-postgres"
  engine                  = "postgres"
  engine_version          = "16.2"
  instance_class          = var.env == "prod" ? "db.r6g.large" : "db.t3.medium"
  allocated_storage       = var.env == "prod" ? 100 : 20
  storage_type            = "gp3"
  storage_encrypted       = true
  kms_key_id              = var.kms_key_id
  db_name                 = "omnicart"
  username                = "omnicart_admin"
  password                = random_password.db.result
  multi_az                = var.env == "prod" ? true : false
  db_subnet_group_name    = aws_db_subnet_group.main.name
  vpc_security_group_ids  = [aws_security_group.rds.id]
  backup_retention_period = 7
  deletion_protection     = var.env == "prod"
  skip_final_snapshot     = var.env != "prod"
  tags = { Name = "omnicart-${var.env}-rds" }
}

resource "random_password" "db" {
  length  = 32
  special = true
}

output "endpoint" { value = aws_db_instance.main.endpoint }
output "db_name"  { value = aws_db_instance.main.db_name }
