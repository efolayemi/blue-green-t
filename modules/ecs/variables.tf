variable "project_name" {
    description = "alb project name"
    type = string
    default = "blue-green"
}

variable "environment" {
    description = "Environment (dev/staging/pro)"
    type = string
    default = "Environment"
}

variable "aws_region"{
    description = "AWS region"
    type = string
    default = "eu-west-2"
}

variable "private_subnet_ids" {
    description = "Private subnet IDs (minimum 2)"
    type = list(string)
}

variable "ecs_security_group_id" {
    description = "ECS security group ID"
    type = string
}

variable "execution_role_arn" {
    description = "Task execution role ARN"
    type = string
}

variable "task_role_arn" {
    description = "task_role_arn"
    type = string
}

variable "ecr_repository_url" {
    description = "ecr_repository_url"
    type = string 

}

variable "container_name" {
    description = "container_name"
    type = string
    default     = "blue-green-app"
}

variable "target_group_arn" {
    description = "target_group_arn"
    type = string
}

variable "alb_listener_arn" {
    description = "alb_listener_arn"
    type = string
}

variable "log_retention_days" {
    description = "CloudWatch log retention"
    type = number
    default = 7
}

variable "task_cpu" {
    description = "CPU units (256/512/1024/2048/4096)"
    type = string 
    default = "256"
}

variable "task_memory" {
    description = "Memory in MB"
    type = string 
    default = "512"
}

variable "image_tag" {
    description = "Docker image tag"
    type = string 
    default = "latest"
}

variable "container_port" {
    description = "Container port (1-65535)"
    type = number 
    default = 80
}

variable "environment_variables" {
    description = "Environment variables"
    type = list(object)
    default = []
}

variable "health_check_path" {
description = ""
type = string
default = "/"
}

variable "desired_count" {
    description = "Desired task count (0-10000)"
    type = number 
    default = 2
}