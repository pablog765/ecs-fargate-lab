variable "region" { type = string; default = "us-east-1" }
variable "db_user" { type = string; default = "labuser" }
variable "db_password" { type = string; sensitive = true }
variable "db_name" { type = string; default = "labdb" }
variable "db_instance_class" { type = string; default = "db.t3.micro" }
