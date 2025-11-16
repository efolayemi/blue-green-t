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

variable "account_id" {
  description = "AWS account ID"
  type        = string
}

variable "codestar_connection_arn" {
  description = "CodeStar connection ARN for GitHub"
  type        = string
}

variable "repository_id" {
  description = "GitHub repository (username/repo)"
  type        = string
}

variable "branch_name" {
  description = "Branch name to trigger builds"
  type        = string
}

variable "buildspec_path" {
  description = "Path to the buildspec.yml file"
  type        = string
}

variable "artifacts_bucket_force_destroy" {
  description = "Force destroy artifacts bucket"
  type        = bool
  default     = false
}

variable "ecr_repository_name" {
  description = "ECR repository name"
  type        = string
}

variable "container_name" {
  description = "ECS container name"
  type        = string
}

variable "ecs_cluster_name" {
  description = "ECS cluster name"
  type        = string
}

variable "ecs_service_name" {
  description = "ECS service name"
  type        = string
}

variable "prod_listener_arn" {
  description = "Production listener ARN"
  type        = string
}

variable "test_listener_arn" {
  description = "Test listener ARN"
  type        = string
}

variable "blue_target_group_name" {
  description = "Blue target group name"
  type        = string
}

variable "green_target_group_name" {
  description = "Green target group name"
  type        = string
}

variable "blue_termination_wait_time" {
  description = "Wait time before terminating blue"
  type        = number
  default     = 5
}

variable "build_timeout" {
  description = "Build timeout in minutes"
  type        = number
  default     = 60
}

variable "build_compute_type" {
  description = "CodeBuild compute type"
  type        = string
  default     = "BUILD_GENERAL1_SMALL"
}

variable "build_image" {
  description = "CodeBuild Docker image"
  type        = string
  default     = "aws/codebuild/standard:5.0"
}
