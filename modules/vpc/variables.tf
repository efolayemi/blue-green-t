variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
    description = "Public Subnet cidrs"
    type = string
    default = ["10.0.1.0/24", "10.0.2.0/24"]
}
variable "private_subnet_cidrs" {
    description = "Private Subnet cidrs"
    type = string
    default = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["eu-west-2a", "eu-west-2b"]
}

variable "project_name" {
    description = "Project name"
    type = string
    default = "blue-green"
}

variable "environment" {
    description = "Environment name" #dev, staging, prod
    type = string
    default = dev
}