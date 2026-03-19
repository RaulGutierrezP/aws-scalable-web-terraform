variable "vpc_cidr" {
  description = "CIDR de la VPC"
  type        = string
}

variable "public_subnets" {
  description = "CIDRs de subnets públicas"
  type        = list(string)
}

variable "private_subnets" {
  description = "CIDRs de subnets privadas (EC2)"
  type        = list(string)
}

variable "database_subnets" {
  description = "CIDRs de subnets para RDS"
  type        = list(string)
}

variable "azs" {
  description = "Availability Zones"
  type        = list(string)
}