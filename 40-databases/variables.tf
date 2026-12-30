variable "project" {
  type = string
  default = "roboshop"
}

variable "environment" {
  default = "dev"
}

variable "mysql_root_password" {
    type = string
}

variable "ami_id" {
    type = string
    default = {} 
}

