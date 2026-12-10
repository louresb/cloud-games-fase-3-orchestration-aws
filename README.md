<!-- readme-language: pt-BR -->

# FIAP Cloud Games - Orchestration AWS (Fase 3)

## 1. Visao geral do sistema

Este repositorio centraliza a documentacao arquitetural e a infraestrutura da plataforma FIAP Cloud Games na Fase 3.

A solucao adota arquitetura de microsservicos orientada a eventos, com foco em escalabilidade, desacoplamento e observabilidade em ambiente AWS.

## 2. Arquitetura AWS (Fase 3)

A arquitetura final do sistema e composta por:

- Amazon ECR para armazenamento e versionamento de imagens de container.
- Amazon ECS com AWS Fargate para execucao dos microsservicos.
- Amazon SQS como backbone de comunicacao assincrona por eventos.
- AWS Lambda para processamento de notificacoes.
- Amazon CloudWatch para logs e monitoramento operacional.
- Terraform para provisionamento e evolucao da infraestrutura como codigo.

## 3. Diagrama de arquitetura global (Mermaid)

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

## 4. Descricao dos microsservicos

### Users
- Responsavel por cadastro de usuarios, autenticacao e autorizacao.
- Expoe funcionalidades de identidade para os demais dominios.

### Catalog
- Responsavel por catalogo de jogos e regras de negocio de compra.
- Publica eventos de dominio para inicio de processamento assincrono.

### Payments
- Responsavel pelo processamento de pagamentos.
- Publica eventos de resultado de pagamento para continuidade do fluxo.

### Notifications (Lambda)
- Implementado em AWS Lambda para processamento orientado a eventos.
- Consome mensagens da camada assincrona e executa envio de notificacoes.

## 5. Comunicacao entre servicos

A comunicacao assincrona utiliza Amazon SQS como backbone de eventos entre os componentes de dominio.

Padrao adotado:
- Produtores publicam eventos de negocio no SQS.
- Consumidores processam eventos de forma desacoplada.
- Falhas transitorias podem ser tratadas por retry e politicas de fila.

## 6. Fluxo assincrono principal (Mermaid)

```mermaid
flowchart LR
    Catalog[Catalog Service] --> SQS[(Amazon SQS)]
    Payments[Payments Service] --> SQS
    SQS --> Lambda[Notifications Lambda]
```

## 7. Infraestrutura AWS

### Amazon ECR
- Repositorios de imagem para Users, Catalog, Payments e artefatos relacionados.

### Amazon ECS/Fargate
- Runtime de execucao para servicos conteinerizados.
- Escalabilidade horizontal por servico e isolamento por task.

### Amazon SQS
- Canal central de mensageria assincrona entre dominios.

### AWS Lambda
- Camada de processamento de notificacoes acionada por eventos.

### Amazon CloudWatch
- Centralizacao de logs, metricas e visibilidade operacional.

### Terraform
- Provisionamento da infraestrutura AWS e padronizacao de ambientes.

## 8. Como executar (alto nivel)

1. Configurar credenciais AWS e variaveis de ambiente do projeto.
2. Provisionar infraestrutura com Terraform no diretorio terraform.
3. Buildar imagens dos microsservicos e publicar no Amazon ECR.
4. Atualizar definicoes de deploy para uso das imagens publicadas.
5. Executar servicos em Amazon ECS/Fargate e validar saude das aplicacoes.
6. Validar fluxo assincrono via Amazon SQS e processamento em AWS Lambda.
7. Acompanhar logs e metricas no Amazon CloudWatch.

## 9. Repositorios relacionados

- Users: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-users
- Catalog: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-catalog
- Payments: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-payments
- Notifications: https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-notifications
