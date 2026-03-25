![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?logo=kubernetes&logoColor=white)
![Docker](https://img.shields.io/badge/Docker-2496ED?logo=docker&logoColor=white)
![RabbitMQ](https://img.shields.io/badge/RabbitMQ-FF6600?logo=rabbitmq&logoColor=white)

# Tech Challenge - FIAP Cloud Games - 10NETT - Grupo 30 - Fase 3

## Sumário 📝

- Documentos
  - [Instruções TC Fase 3](./docs/TC-NETT-FASE-2.md)
  - [Processo de Colaboração](./docs/PROCESSO-COLABORACAO.md)
  - [Fluxos](./docs/Fluxos/README.md)
- Como rodar o projeto
  - [com Docker Compose](./docs/Compose/README.md)
  - [com Kubernetes](./docs/Kubernetes/README.md)
- [Estrutura de pastas de cada repositório](#estrutura-de-pastas-de-cada-repositorio)
- [Como Adicionar migrações e atualizar banco de dados](#como-adicionar-migracoes-e-atualizar-banco-de-dados)

---

<a id="sobre-o-projeto"></a>

## 🎯 Sobre o Projeto

Este repositório é responsável pela orquestração de todos os microsserviços da plataforma FIAP Cloud Games (FCG) desenvolvida na Fase 3 do Tech Challenge. 
A aplicação evoluiu de uma **arquitetura monolítica** para uma **arquitetura de microsserviços orientada a eventos**, composta por:

| Microsserviço | Repositório | Responsabilidade |
|--------------|-------------|------------------|
| **Users API** | [cloud-games-fase-3-users](https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-users) | Cadastro, autenticação (JWT) e autorização |
| **Catalog API** | [cloud-games-fase-3-catalog](https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-catalog) | CRUD de jogos e fluxo de compra |
| **Payments Worker** | [cloud-games-fase-3-payments](https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-payments) | Processamento de pagamentos |
| **Notifications Worker** | [cloud-games-fase-3-notifications](https://github.com/FIAP-10NETT-Grupo-30/cloud-games-fase-3-notifications) | Envio de notificações por e-mail |

**Infraestrutura:**

- **SQL Server**:  3 bancos de dados isolados (Users, Catalog, Payments)
- **RabbitMQ**:  Comunicação assíncrona via eventos
- **Loki + Grafana**: Agregação e visualização de logs

---

<a id="estrutura-de-pastas-de-cada-repositorio"></a>
## Estrutura de pastas de cada repositório 📁

```
├── cloud-games-fase-3-orchestration-aws/		# Orquestração com Docker Compose e Kubernetes
│ ├── docs/
│ │ ├── Compose/							# Pasta com documentação do Docker Compose
│ │ ├── Kubernetes/							# Pasta com documentação do Kubernetes
│ │ ├── Fluxos/								# Pasta de fluxos
│ │ ├── FLUXOS.md							# Sumário dos fluxos
│ │ ├── PROCESSO-COLABORACAO.md				# Processo de Colaboração
│ │ └── TC-NETT-FASE-2.md					# Instruções do Tech Challenge Fase 3
│ │
│ ├── k8s/									# Manifests do Kubernetes
│ │
│ ├── scripts/
│ │ ├── docker-compose-commands.ps1			# Script para gerenciar os Docker Composes
│ │ ├── manage-migrations.ps1				# Script para gerenciar migrações
│ │ └── open-user-secrets.ps1				# Script para abrir o user-secrets de cada microsserviço
│ │
│ ├── .env									# Arquivo de variáveis de ambiente (não comitado)
│ ├── .env.example							# Exemplo de arquivo de variáveis de ambiente
│ ├── docker-compose.infra.yaml				# Arquivo Docker Compose para infraestrutura
│ ├── docker-compose.users.yaml				# Arquivo Docker Compose para microsserviço de Usuários
│ ├── docker-compose.catalog.yaml			# Arquivo Docker Compose para microsserviço de Catálogo
│ ├── docker-compose.payments.yaml			# Arquivo Docker Compose para microsserviço de Pagamentos
│ ├── docker-compose.notifications.yaml		# Arquivo Docker Compose para microsserviço de Notificações
│ └── README.md
│
├── cloud-games-fase-3-users/				# Microsserviço de Usuários
│ ├── .config/
│ │ └── dotnet-tools.json					# Configurações de ferramentas do .NET CLI (EF Core)
│ │
│ ├── docs/
│ │
│ ├── k8s/									# Manifests do Kubernetes
│ │
│ ├── src/
│ │ ├── Fiap.CloudGames.Api/				# Camada de API
│ │ ├── Fiap.CloudGames.Application/		# Serviços de aplicação e casos de uso
│ │ ├── Fiap.CloudGames.Domain/				# Entidades, Value Objects, Enums e Interfaces
│ │ └── Fiap.CloudGames.Infrastructure/		# Implementações de persistência e integrações externas
│ │
│ ├── tests/
│ │ └── Fiap.CloudGames.Tests/				# Testes Unitários
│ │
│ ├── .dockerignore							# Arquivo para ignorar arquivos no build do Docker
│ ├── .editorconfig							# Configurações do Editor
│ ├── .gitattributes						# Configurações do Git
│ ├── .gitignore							# Arquivo para ignorar arquivos no Git
│ ├── Dockerfile							# Arquivo Dockerfile para build da imagem
│ ├── cloud-games-fase-3-users.sln			# Solução do Visual Studio
│ └── README.md
│
├── cloud-games-fase-3-catalog/				# Microsserviço de Catálogo
│ ├── .config/
│ │ └── dotnet-tools.json					# Configurações de ferramentas do .NET CLI (EF Core)
│ │
│ ├── docs/
│ │
│ ├── k8s/									# Manifests do Kubernetes
│ │
│ ├── src/
│ │ ├── Fiap.CloudGames.Api/				# Camada de API
│ │ ├── Fiap.CloudGames.Application/		# Serviços de aplicação e casos de uso
│ │ ├── Fiap.CloudGames.Domain/				# Entidades, Value Objects, Enums e Interfaces
│ │ └── Fiap.CloudGames.Infrastructure/		# Implementações de persistência e integrações externas
│ │
│ ├── tests/
│ │ └── Fiap.CloudGames.Tests/				# Testes Unitários
│ │
│ ├── .dockerignore							# Arquivo para ignorar arquivos no build do Docker
│ ├── .editorconfig							# Configurações do Editor
│ ├── .gitattributes						# Configurações do Git
│ ├── .gitignore							# Arquivo para ignorar arquivos no Git
│ ├── Dockerfile							# Arquivo Dockerfile para build da imagem
│ ├── cloud-games-fase-3-catalog.sln		# Solução do Visual Studio
│ └── README.md
│
├── cloud-games-fase-3-payments/			# Microsserviço de Pagamentos
│ ├── .config/
│ │ └── dotnet-tools.json					# Configurações de ferramentas do .NET CLI (EF Core)
│ │
│ ├── docs/
│ │
│ ├── k8s/									# Manifests do Kubernetes
│ │
│ ├── src/
│ │ ├── Fiap.CloudGames.Worker/				# Camada de Worker
│ │ ├── Fiap.CloudGames.Application/		# Serviços de aplicação e casos de uso
│ │ ├── Fiap.CloudGames.Domain/				# Entidades, Value Objects, Enums e Interfaces
│ │ └── Fiap.CloudGames.Infrastructure/		# Implementações de persistência e integrações externas
│ │
│ ├── tests/
│ │ └── Fiap.CloudGames.Tests/				# Testes Unitários
│ │
│ ├── .dockerignore							# Arquivo para ignorar arquivos no build do Docker
│ ├── .editorconfig							# Configurações do Editor
│ ├── .gitattributes						# Configurações do Git
│ ├── .gitignore							# Arquivo para ignorar arquivos no Git
│ ├── Dockerfile							# Arquivo Dockerfile para build da imagem
│ ├── cloud-games-fase-3-payments.sln		# Solução do Visual Studio
│ └── README.md
│
└── cloud-games-fase-3-notifications/		# Microsserviço de Notificações
  ├── .config/
  │ └── dotnet-tools.json					# Configurações de ferramentas do .NET CLI (EF Core)
  │
  ├── docs/
  │
  ├── k8s/									# Manifests do Kubernetes
  │
  ├── src/
  │ ├── Fiap.CloudGames.Worker/				# Camada de Worker
  │ ├── Fiap.CloudGames.Application/		# Serviços de aplicação e casos de uso
  │ ├── Fiap.CloudGames.Domain/				# Entidades, Value Objects, Enums e Interfaces
  │ └── Fiap.CloudGames.Infrastructure/		# Implementações de persistência e integrações externas
  │
  ├── tests/
  │ └── Fiap.CloudGames.Tests/				# Testes Unitários
  │
  ├── .dockerignore							# Arquivo para ignorar arquivos no build do Docker
  ├── .editorconfig							# Configurações do Editor
  ├── .gitattributes						# Configurações do Git
  ├── .gitignore							# Arquivo para ignorar arquivos no Git
  ├── Dockerfile							# Arquivo Dockerfile para build da imagem
  ├── cloud-games-fase-3-notifications.sln			# Solução do Visual Studio
  └── README.md
```

---

<a id="como-adicionar-migracoes-e-atualizar-banco-de-dados"></a>
## Como Adicionar migrações e atualizar banco de dados 🛠️

Abra o terminal e navegue até o diretório de orquestração:
``` bash
cd .\cloud-games-fase-3-orchestration-aws\
```

Script para adicionar uma nova migração:
``` bash
# service_name = users|catalog|payments|notifications
.\scripts\manage-migrations.ps1 service_name add "MigrationName"
```

Script para atualizar o banco de dados:
``` bash
# service_name = users|catalog|payments|notifications
.\scripts\manage-migrations.ps1 service_name update
```

Script para remover a última migração (que esteja pendente de atualização no banco de dados):
``` bash
# service_name = users|catalog|payments|notifications
.\scripts\manage-migrations.ps1 service_name remove
```
