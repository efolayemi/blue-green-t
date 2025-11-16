terraform {
  required_version = ">= 1.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = var.project_name
      Environment = var.environment
      ManagedBy   = "Terraform"
    }
  }
}

# ----------------------------
# VPC MODULE
# ----------------------------
module "vpc" {
  source       = "./modules/vpc"
  project_name = var.project_name
  environment  = var.environment
  cidr_block   = var.vpc_cidr
}

# ----------------------------
# SECURITY GROUP MODULE
# ----------------------------
module "security_group" {
  source          = "./modules/security-groups"
  project_name    = var.project_name
  environment     = var.environment
  vpc_id          = module.vpc.vpc_id
}

# ----------------------------
# ALB MODULE
# ----------------------------
module "alb" {
  source                   = "./modules/alb"
  project_name             = var.project_name
  environment              = var.environment
  vpc_id                   = module.vpc.vpc_id
  public_subnets           = module.vpc.public_subnets
  alb_security_group_id    = module.security_group.alb_security_group_id
}

# ----------------------------
# ECS MODULE
# ----------------------------
module "ecs" {
  source                    = "./modules/ecs" 
  project_name              = var.project_name
  environment               = var.environment
  vpc_id                    = module.vpc.vpc_id
  private_subnets           = module.vpc.private_subnets
  ecs_task_cpu              = var.ecs_task_cpu
  ecs_task_memory           = var.ecs_task_memory
  container_port            = var.container_port
  container_name            = var.container_name
  ecr_repository_name       = var.ecr_repository_name
  alb_listener_arn          = module.alb.alb_listener_arn
  ecs_security_group_id     = module.security_group.ecs_security_group_id
}

# ----------------------------
# CI/CD MODULE
# ----------------------------
module "cicd" {
  source               = "./modules/cicd"

  project_name         = var.project_name
  environment          = var.environment
  aws_region           = var.aws_region

  github_owner         = var.github_owner
  github_repo          = var.github_repo
  github_branch        = var.github_branch
  github_token         = var.github_token

  ecr_repository_name  = var.ecr_repository_name
  container_name       = var.container_name

  build_compute_type   = var.build_compute_type
  build_image          = var.build_image
  buildspec_path       = var.buildspec_path
  build_timeout        = var.build_timeout
}
