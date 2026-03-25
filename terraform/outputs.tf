# Repository URLs used by CI/CD and image push workflows.

output "users_ecr_repository_url" {
	description = "ECR repository URL for users service."
	value       = aws_ecr_repository.users.repository_url
}

output "payments_ecr_repository_url" {
	description = "ECR repository URL for payments service."
	value       = aws_ecr_repository.payments.repository_url
}

output "notifications_ecr_repository_url" {
	description = "ECR repository URL for notifications service."
	value       = aws_ecr_repository.notifications.repository_url
}

output "catalog_ecr_repository_url" {
	description = "ECR repository URL for catalog service."
	value       = aws_ecr_repository.catalog.repository_url
}

output "main_sqs_queue_url" {
	description = "URL of the main SQS queue for payment/notification flow."
	value       = aws_sqs_queue.payment_notification.url
}

output "main_sqs_queue_arn" {
	description = "ARN of the main SQS queue for payment/notification flow."
	value       = aws_sqs_queue.payment_notification.arn
}

output "ecs_cluster_name" {
	description = "ECS cluster name for the first Fargate deployment."
	value       = aws_ecs_cluster.main.name
}

output "notifications_ecs_service_name" {
	description = "ECS service name for notifications."
	value       = aws_ecs_service.notifications.name
}

output "notifications_task_definition_arn" {
	description = "Task definition ARN used by notifications service."
	value       = aws_ecs_task_definition.notifications.arn
}

output "notifications_log_group_name" {
	description = "CloudWatch log group name for notifications container logs."
	value       = aws_cloudwatch_log_group.notifications.name
}
