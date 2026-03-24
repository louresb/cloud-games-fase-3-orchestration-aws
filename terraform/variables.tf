variable "aws_region" {
  type        = string
  description = "AWS region for deployment"
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Environment name (dev, staging, prod)"
  
  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "project_name" {
  type        = string
  description = "Project name for resource naming"
  default     = "cloud-games"
}

variable "catalog_image_uri" {
  type        = string
  description = "ECR image URI for catalog service"
  default     = ""
}

variable "users_image_uri" {
  type        = string
  description = "ECR image URI for users service"
  default     = ""
}

variable "payments_image_uri" {
  type        = string
  description = "ECR image URI for payments service"
  default     = ""
}

variable "notifications_image_uri" {
  type        = string
  description = "ECR image URI for notifications service"
  default     = ""
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply to all resources"
  default     = {}
}
