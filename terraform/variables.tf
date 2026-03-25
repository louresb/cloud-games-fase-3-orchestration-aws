# Variables for the initial academic-friendly scaffold.
#
# Intended use:
# - Standardize names and environment values before adding resources.
# - Keep service naming explicit to match the current solution shape.

variable "project_name" {
  type        = string
  description = "Project identifier used as a naming prefix."
  default     = "cloud-games"
}

variable "environment" {
  type        = string
  description = "Environment name (for example: dev, staging, prod)."
  default     = "dev"
}

variable "aws_region" {
  type        = string
  description = "AWS region used by the provider."
  default     = "us-east-1"
}

variable "ecr_users_repository_name" {
  type        = string
  description = "ECR repository name for the users service image."
  default     = "cloud-games-users-svc"
}

variable "ecr_payments_repository_name" {
  type        = string
  description = "ECR repository name for the payments service image."
  default     = "cloud-games-payments-svc"
}

variable "ecr_notifications_repository_name" {
  type        = string
  description = "ECR repository name for the notifications service image."
  default     = "cloud-games-notifications-svc"
}

variable "ecr_catalog_repository_name" {
  type        = string
  description = "ECR repository name for the catalog service image."
  default     = "cloud-games-catalog-svc"
}

variable "main_sqs_queue_name" {
  type        = string
  description = "Main SQS queue name for the payment/notification async flow."
  default     = "payment-notification-flow"
}

variable "main_sqs_queue_name_prefix" {
  type        = string
  description = "Optional prefix for main_sqs_queue_name (for example project or environment)."
  default     = "cloud-games"
}

variable "notifications_image_uri" {
  type        = string
  description = "Full ECR image URI for notifications ECS task."
  default     = "767397954186.dkr.ecr.us-east-1.amazonaws.com/cloud-games-notifications-svc:aws-sqs"
}

variable "notifications_service_name" {
  type        = string
  description = "Name used for ECS service, task family, and related resources."
  default     = "notifications"
}

variable "notifications_task_cpu" {
  type        = number
  description = "CPU units for notifications task definition."
  default     = 256
}

variable "notifications_task_memory" {
  type        = number
  description = "Memory (MiB) for notifications task definition."
  default     = 512
}

variable "notifications_desired_count" {
  type        = number
  description = "Desired number of notifications ECS tasks."
  default     = 1
}

variable "notifications_log_retention_days" {
  type        = number
  description = "CloudWatch log retention for notifications container logs."
  default     = 7
}
