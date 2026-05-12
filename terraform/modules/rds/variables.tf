variable "project_name" {}
variable "environment" {}
variable "private_subnet_ids" { type = list(string) }
variable "vpc_id" {}
variable "eks_node_sg_id" {}
variable "db_username" {}
variable "db_password" { sensitive = true }
