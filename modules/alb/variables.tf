variable "vpc_id" {
    description = "vpc ID"
    type = string
    default = "vpc"
}

variable "project_name" {
    description = "alb project name"
    type = string
    default = "blue-green"
}

variable "alb_security_group_id" {
    description = "security group for the alb application"
    type = string
   }

variable "environment" {
    description = "Environment (dev/staging/pro)"
    type = string
    default = "Environment"
}

variable "public_subnet_ids" {
    description = "Public subnet IDs (minimum 2)"
    type = list(string)
}

variable "enable_deletion_protection" {
    description = "Protect ALB from deletion"
    type = bool
    default = false
}

variable "container_port" {
    description = "Container port (1-65535)"
    type = number
    default = 80
}
variable "health_check_healthy_threshold" {
    description = "Healthy threshold (2-10)"
    type = number
    default = 2
}

variable "health_check_interval" {
    description = "Interval (5-300 seconds)"
    type = number
    default = 30
}

variable "health_check_matcher" {
    description = "Success HTTP codes"
    type = string
    default = "200-299"
}

variable "health_check_path" {
    description = "Health check endpoint"
    type = string
    default = "/"
}

variable "health_check_timeout" {
    description = "Timeout (2-120 seconds)"
    type = number 
    default = 5
}
variable "health_check_unhealthy_threshold" {
    description = "Unhealthy threshold (2-10)"
    type = number 
    default = 3
}

