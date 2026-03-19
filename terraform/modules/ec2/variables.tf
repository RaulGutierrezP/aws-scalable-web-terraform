variable "private_subnets" {
  type = list(string)
}

variable "ec2_sg" {
  type = string
}

variable "target_group_arn" {
  type = string
}

variable "db_endpoint" {
  type = string
}

variable "db_user" {
  type = string
}

variable "db_password" {
  type = string
}