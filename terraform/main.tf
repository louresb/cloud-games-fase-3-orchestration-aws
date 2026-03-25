# Minimal first resources: one ECR repository per existing service.

resource "aws_ecr_repository" "users" {
	name = var.ecr_users_repository_name
}

resource "aws_ecr_repository" "payments" {
	name = var.ecr_payments_repository_name
}

resource "aws_ecr_repository" "notifications" {
	name = var.ecr_notifications_repository_name
}

resource "aws_ecr_repository" "catalog" {
	name = var.ecr_catalog_repository_name
}

# Main async queue shared by payment and notification flow.
resource "aws_sqs_queue" "payment_notification" {
	name = var.main_sqs_queue_name_prefix != "" ? "${var.main_sqs_queue_name_prefix}-${var.main_sqs_queue_name}" : var.main_sqs_queue_name
}

# Use default networking to keep the first ECS deployment simple.
data "aws_vpc" "default" {
	default = true
}

data "aws_subnets" "default" {
	filter {
		name   = "vpc-id"
		values = [data.aws_vpc.default.id]
	}
}

resource "aws_ecs_cluster" "main" {
	name = "${var.project_name}-${var.environment}-ecs"
}

resource "aws_cloudwatch_log_group" "notifications" {
	name              = "/ecs/${var.project_name}-${var.environment}-${var.notifications_service_name}"
	retention_in_days = var.notifications_log_retention_days
}

resource "aws_security_group" "notifications_ecs" {
	name        = "${var.project_name}-${var.environment}-${var.notifications_service_name}-ecs-sg"
	description = "Security group for notifications ECS tasks"
	vpc_id      = data.aws_vpc.default.id

	egress {
		from_port   = 0
		to_port     = 0
		protocol    = "-1"
		cidr_blocks = ["0.0.0.0/0"]
	}
}

resource "aws_ecs_task_definition" "notifications" {
	family                   = "${var.project_name}-${var.environment}-${var.notifications_service_name}"
	requires_compatibilities = ["FARGATE"]
	network_mode             = "awsvpc"
	cpu                      = tostring(var.notifications_task_cpu)
	memory                   = tostring(var.notifications_task_memory)
	execution_role_arn       = "arn:aws:iam::767397954186:role/LabRole"
	task_role_arn            = "arn:aws:iam::767397954186:role/LabRole"

	container_definitions = jsonencode([
		{
			name      = var.notifications_service_name
			image     = var.notifications_image_uri
			essential = true
			environment = [
				{
					name  = "MESSAGING_PROVIDER"
					value = "SQS"
				},
				{
					name  = "MAIN_SQS_QUEUE_URL"
					value = aws_sqs_queue.payment_notification.url
				},
				{
					name  = "AWS_REGION"
					value = var.aws_region
				}
			]
			logConfiguration = {
				logDriver = "awslogs"
				options = {
					awslogs-group         = aws_cloudwatch_log_group.notifications.name
					awslogs-region        = var.aws_region
					awslogs-stream-prefix = "ecs"
				}
			}
		}
	])
}

resource "aws_ecs_service" "notifications" {
	name            = "${var.project_name}-${var.environment}-${var.notifications_service_name}"
	cluster         = aws_ecs_cluster.main.id
	task_definition = aws_ecs_task_definition.notifications.arn
	desired_count   = var.notifications_desired_count
	launch_type     = "FARGATE"

	network_configuration {
		subnets          = data.aws_subnets.default.ids
		security_groups  = [aws_security_group.notifications_ecs.id]
		assign_public_ip = true
	}

	depends_on = [
		aws_cloudwatch_log_group.notifications
	]
}
