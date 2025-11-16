variable "repository_name"{
    description = "this is the name given to the project repository"
    type = string
    default = "blue-green app"
    }

variable "image_tag_mutability" {
    description = "MUTABLE or IMMUTABLE"
    type = string
    default = "mutable"
    }

variable "scan_on_push"{
    description = "vulnerability scanning"
    type = bool
    default = true    
    }

variable "encryption_type" {
    description = "AES256 or KMS"
    type = string 
    default = "AES256"
}

variable "environment" {
    description = "dev, staging, prod"
    type = string
    default = "Dev"
}

variable "max_image_count"{
    description = "Max images to keep (1-1000)"
    type = number
    default = 10
}