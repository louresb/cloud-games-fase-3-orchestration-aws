# FIAP Cloud Games - AWS Orchestration (Phase 3)

## 1. System overview

This repository centralizes the architectural documentation and infrastructure of the FIAP Cloud Games platform in Phase 3.

The solution adopts an event-driven microservices architecture, focused on scalability, decoupling, and observability in an AWS environment.

## 2. AWS Architecture (Phase 3)

The final system architecture consists of:

- Amazon ECR for container image storage and versioning.
- Amazon ECS with AWS Fargate for running microservices.
- Amazon SQS as the backbone for asynchronous event communication.
- AWS Lambda for notification processing.
- Amazon CloudWatch for logs and operational monitoring.
- Terraform for provisioning and evolving infrastructure as code.

## 3. Global architecture diagram (Mermaid)

```mermaid
flowchart TB
    Client[Client Applications]

    subgraph ECS_AWS_Fargate[ECS / AWS Fargate]
        Users[Users Service]
        Catalog[Catalog Service]
        Payments[Payments Service]
    end

    SQS[(Amazon SQS)]
    Lambda[Notifications Lambda]
    CW[(Amazon CloudWatch)]

    Client --> Users
    Client --> Catalog
    Client --> Payments

    Catalog --> SQS
    Payments --> SQS
    SQS --> Lambda

    Users --> CW
    Catalog --> CW
    Payments --> CW
    Lambda --> CW
```

## 4. Microservice descriptions

### Users
- Responsible for user signup, authentication, and authorization.
- Exposes identity features to the other domains.

### Catalog
- Responsible for the game catalog and purchasing business rules.
- Publishes domain events to initiate asynchronous processing.

### Payments
- Responsible for payment processing.
- Publishes payment result events to continue the flow.

### Notifications (Lambda)
- Implemented in AWS Lambda for event-driven processing.
- Consumes messages from the asynchronous layer and sends notifications.

## 5. Communication between services

Asynchronous communication uses Amazon SQS as the event backbone between domain components.

Adopted pattern:
- Producers publish business events to SQS.
- Consumers process events in a decoupled manner.
- Transient failures can be handled through retries and queue policies.

## 6. Main asynchronous flow (Mermaid)

```mermaid
flowchart LR
    Catalog[Catalog Service] --> SQS[(Amazon SQS)]
    Payments[Payments Service] --> SQS
    SQS --> Lambda[Notifications Lambda]
```

## 7. AWS infrastructure

### Amazon ECR
- Image repositories for Users, Catalog, Payments, and related artifacts.

### Amazon ECS/Fargate
- Runtime for containerized services.
- Horizontal scaling per service and isolation per task.

### Amazon SQS
- Central asynchronous messaging channel between domains.

### AWS Lambda
- Event-triggered notification processing layer.

### Amazon CloudWatch
- Centralized logs, metrics, and operational visibility.

### Terraform
- AWS infrastructure provisioning and environment standardization.

## 8. How to run (high level)

1. Configure AWS credentials and project environment variables.
2. Provision infrastructure with Terraform in the terraform directory.
3. Build microservice images and publish them to Amazon ECR.
4. Update deployment definitions to use the published images.
5. Run services on Amazon ECS/Fargate and validate application health.
6. Validate the asynchronous flow through Amazon SQS and processing in AWS Lambda.
7. Monitor logs and metrics in Amazon CloudWatch.

## 9. Related repositories

- Users: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-users
- Catalog: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-catalog
- Payments: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-payments
- Notifications: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-notifications
