# Terraform Scaffold

This folder contains the initial Terraform scaffold for the AWS orchestration layer.

## Current scope

- Terraform and AWS provider configuration
- Input variables for project/environment/region
- Input variables for ECR repository names (users, payments, notifications, catalog)
- Input variable for the main SQS queue name
- No resources yet (intentional)

## File purpose

- `providers.tf`: Terraform version and AWS provider settings.
- `variables.tf`: All input variables used by current and upcoming infrastructure.
- `main.tf`: Placeholder where first resources will be declared.
- `outputs.tf`: Placeholder for outputs once resources exist.
- `terraform.tfvars.example`: Example values for local setup.

## How this should evolve

Keep the evolution small and linear:

1. Add ECR repositories in `main.tf`.
2. Add one SQS queue (and optional DLQ) in `main.tf`.
3. Add outputs for created resources in `outputs.tf`.
4. Optionally add one ECS service after ECR + SQS are stable.

Avoid adding modules early; keep everything readable in a single folder for this phase.
