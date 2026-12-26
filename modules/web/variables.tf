variable "name" {
  type        = string
  description = "Prefix for the name of every resource in this module"
}

variable "vpc_id" {
  type        = string
  description = "VPC to build in"
}

variable "public_subnet_ids" {
  type        = list(string)
  description = "Subnets for the load balancer"
}

variable "app_subnet_ids" {
  type        = list(string)
  description = "Private subnets for the servers"
}

variable "instance_type" {
  type        = string
  description = "Size of each server"
  default     = "t3.micro"
}

variable "min_size" {
  type        = number
  description = "Fewest servers to keep running"
  default     = 2
}

variable "max_size" {
  type        = number
  description = "Most servers to scale up to"
  default     = 4
}
