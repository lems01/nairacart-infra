variable "name" {
  type        = string
  description = "Prefix for the name of every network resource"
}

variable "vpc_cidr" {
  type        = string
  description = "Address range for the whole VPC"
}

variable "azs" {
  type        = list(string)
  description = "Availability zones, one per subnet in each tier"
}

variable "public_subnets" {
  type        = list(string)
  description = "Address ranges for the load balancer and NAT gateway"
}

variable "app_subnets" {
  type        = list(string)
  description = "Address ranges for the servers"
}

variable "db_subnets" {
  type        = list(string)
  description = "Address ranges for the database"
}
