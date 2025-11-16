variable "vpc_id" {
    description = "vpc ID"
    type = string
    default = "vpc"
}

variable "project_name" {
    description = "project name"
    type = string
    default = "blue-green"
}

variable "environment" {
    description ="dev, staging, prod"
    type = string
    default = "dev"
}

variable "container_port" {
    description = "Container listening port (1-65535)"
    type = number
    default = 80
}

