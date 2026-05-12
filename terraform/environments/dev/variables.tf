variable "aws_region" { default = "ap-south-1" }
variable "project_name" { default = "healthcare-devops" }
variable "environment" { default = "dev" }
variable "db_username" { default = "admin" }
variable "db_password" {
  description = "RDS database password. Use TF_VAR_db_password in real usage."
  type        = string
  sensitive   = true
}
