#################################################
# GLOBAL VARIABLES
#################################################

variable "project_name" {
  description = "Project name"
  type        = string
}

variable "environment" {
  description = "Environment (dev/staging/prod)"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

#################################################
# NETWORKING
#################################################

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
}

variable "public_subnet_cidrs" {
  description = "List of public subnet CIDRs"
  type        = list(string)
}

variable "private_subnet_cidrs" {
  description = "List of private subnet CIDRs"
  type        = list(string)
}

#################################################
# ECS CONFIGURATION
#################################################

variable "ecs_task_cpu" {
  description = "CPU for ECS task"
  type        = number
}

variable "ecs_task_memory" {
  description = "Memory for ECS task"
  type        = number
}

variable "container_port" {
  description = "Port container listens on"
  type        = number
}

variable "container_name" {
  description = "Container name in ECS task definition"
  type        = string
}

variable "desired_count" {
  description = "Number of ECS tasks"
  type        = number
}

variable "environment_variables" {
  description = "Env variables for ECS task"
  type        = map(string)
  default     = {}
}

variable "health_check_path" {
  description = "Health check path for ALB/ECS"
  type        = string
}

#################################################
# ECR
#################################################

variable "ecr_repository_name" {
  description = "Name of ECR repo"
  type        = string
}

#################################################
# GITHUB (CICD)
#################################################

variable "github_owner" {
  description = "GitHub username/organization"
  type        = string
}

variable "github_repo" {
  description = "GitHub repo name"
  type        = string
}

variable "github_branch" {
  description = "Branch to trigger pipeline"
  type        = string
}

variable "github_token" {
  description = "GitHub PAT"
  type        = string
  sensitive   = true
}

#################################################
# CODESTAR / CODEPIPELINE VARIABLES
#################################################

variable "codestar_connection_arn" {
  description = "CodeStar connection ARN for GitHub"
  type        = string
}

variable "repository_id" {
  description = "Repository name for CodePipeline"
  type        = string
}

variable "branch_name" {
  description = "Repo branch for CodePipeline"
  type        = string
}

#################################################
# CODEBUILD
#################################################

variable "build_compute_type" {
  description = "CodeBuild compute type"
  type        = string
}

variable "build_image" {
  description = "Docker image for CodeBuild"
  type        = string
}

variable "buildspec_path" {
  description = "Path to buildspec.yml"
  type        = string
}

variable "build_timeout" {
  description = "Build timeout in minutes"
  type        = number
}
