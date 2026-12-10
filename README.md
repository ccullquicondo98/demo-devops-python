
# Django REST API | Azure DevOps Challenge

<p align="center">
  **Containerized Application · Infrastructure as Code · Kubernetes · CI/CD**
</p>


---

## Table of Contents

- [1. Project Overview](#1-project-overview)
- [2. Architecture](#2-architecture)
- [3. Technologies](#3-technologies)
- [4. Repository Structure](#4-repository-structure)
- [5. Local Development](#5-local-development)
- [6. Testing and Code Quality](#6-testing-and-code-quality)
- [7. Azure Infrastructure](#7-azure-infrastructure)
- [8. Kubernetes Deployment](#8-kubernetes-deployment)
- [9. CI/CD Pipeline](#9-cicd-pipeline)
- [10. Deployment and Validation](#10-deployment-and-validation)
- [11. Considerations and Future Improvements](#11-considerations-and-future-improvements)

---

## 1. Project Overview

This project implements a containerized REST API using **Django REST Framework** and **PostgreSQL**, supported by an automated DevOps workflow and cloud infrastructure deployed on Microsoft Azure.

The solution demonstrates an end-to-end DevOps implementation, covering:

- Application development and containerization.
- Infrastructure as Code (IaC) using Terraform.
- Kubernetes orchestration with Azure Kubernetes Service (AKS).
- Automated testing and code quality analysis.
- Container vulnerability scanning.
- Continuous Integration and Continuous Deployment (CI/CD).

The application is packaged as a Docker image, published to GitHub Container Registry (GHCR), and deployed to AKS.

> **Infrastructure status:** The Azure environment was successfully provisioned and validated during the challenge. It was subsequently destroyed to avoid additional cloud costs.

### Key Highlights

| Area | Implementation |
|---|---|
| Application | Django REST API |
| Database | PostgreSQL |
| Containerization | Docker and Docker Compose |
| Infrastructure | Terraform on Microsoft Azure |
| Orchestration | Azure Kubernetes Service |
| Secrets Management | Azure Key Vault and Workload Identity |
| CI/CD | GitHub Actions |
| Code Quality | Ruff |
| Testing | Django Tests and Coverage.py |
| Security Scanning | Trivy |
| Container Registry | GitHub Container Registry |

---

## 2. Architecture

The solution is organized into three main layers: application, cloud infrastructure, and CI/CD automation.

### 2.1. Solution Architecture

```mermaid
flowchart TB
    subgraph DEV["Development"]
        A[Developer]
        B[GitHub Repository]
        A --> B
    end

    subgraph CICD["CI/CD - GitHub Actions"]
        C[Code Build]
        D[Unit Tests]
        E[Static Analysis]
        F[Code Coverage]
        G[Docker Build and Push]
        H[Trivy Scan]
        I[Manual Approval]

        C --> D --> E --> F --> G --> H --> I
    end

    subgraph REGISTRY["Container Registry"]
        N[GitHub Container Registry]
    end

    subgraph AZURE["Microsoft Azure"]
        J[Azure Kubernetes Service]
        K[Azure Key Vault]
        L[PostgreSQL Flexible Server]
        M[Virtual Network]

        J --> K
        J --> L
        J --- M
    end

    B --> C
    G --> N
    I --> J
    N --> J
```

### 2.2. Application Architecture

The Django application runs inside a Docker container and connects to PostgreSQL.

- **Django REST Framework:** Exposes the API endpoints.
- **Gunicorn:** Serves the application.
- **PostgreSQL:** Persists application data.
- **Docker:** Packages the application and its dependencies.
- **Docker Compose:** Orchestrates the local application and database containers.

### 2.3. Azure Infrastructure Architecture

The cloud environment is defined using Terraform and includes:

- Azure Resource Group.
- Virtual Network with dedicated subnets.
- Azure Kubernetes Service.
- Azure Database for PostgreSQL Flexible Server with private networking.
- Azure Private DNS Zone.
- Azure Key Vault.
- User-assigned managed identities.
- Workload Identity federation.

### 2.4. CI/CD Architecture

GitHub Actions automates the validation, packaging, scanning, and deployment processes.

The pipeline integrates with GHCR to publish container images and uses Kubernetes manifests to deploy the application to AKS.

---

## 3. Technologies

| Category | Technology | Purpose |
|---|---|---|
| Language | Python 3.11 | Application development |
| Framework | Django 4.2 | Backend application |
| API | Django REST Framework | REST API implementation |
| Database | PostgreSQL | Data persistence |
| Database Driver | Psycopg 3 | PostgreSQL connectivity |
| Application Server | Gunicorn | Production application server |
| Static Files | WhiteNoise | Static file serving |
| Containers | Docker | Application packaging |
| Local Orchestration | Docker Compose | Local development environment |
| Cloud | Microsoft Azure | Infrastructure hosting |
| IaC | Terraform | Infrastructure provisioning |
| Container Orchestration | AKS | Application deployment |
| Secrets Management | Azure Key Vault | Secure secret storage |
| Container Registry | GHCR | Docker image storage |
| CI/CD | GitHub Actions | Pipeline automation |
| Code Quality | Ruff | Static code analysis |
| Coverage | Coverage.py | Test coverage reports |
| Security | Trivy | Container vulnerability scanning |
| Kubernetes Configuration | YAML / Kustomize | Kubernetes resource management |

---

## 4. Repository Structure

```text
.
├── api/
│   ├── migrations/
│   ├── health.py
│   ├── models.py
│   ├── serializers.py
│   ├── tests.py
│   ├── urls.py
│   └── views.py
│
├── demo/
│   ├── settings.py
│   ├── urls.py
│   ├── asgi.py
│   └── wsgi.py
│
├── infra/
│   └── terraform/
│       ├── aks.tf
│       ├── keyvault-identity.tf
│       ├── main.tf
│       ├── network.tf
│       ├── postgresql.tf
│       ├── outputs.tf
│       ├── providers.tf
│       └── variables.tf
│
├── k8s/
│   └── base/
│       ├── configmap.yaml
│       ├── deployment.yaml
│       ├── hpa.yaml
│       ├── ingress.yaml
│       ├── kustomization.yaml
│       ├── migration-job.yaml
│       ├── namespace.yaml
│       ├── secret-provider-class.yaml
│       ├── service.yaml
│       └── serviceaccount.yaml
│
├── .github/
│   └── workflows/
│       └── pipeline.yml
│
├── .dockerignore
├── .gitignore
├── Dockerfile
├── compose.yaml
├── manage.py
├── pyproject.toml
├── requirements.txt
└── README.md
```

### Main Components

| Directory / File | Description |
|---|---|
| `api/` | API application, models, serializers, views, and tests |
| `demo/` | Django project configuration |
| `infra/terraform/` | Azure infrastructure definitions |
| `k8s/base/` | Kubernetes application manifests |
| `.github/workflows/` | CI/CD pipeline configuration |
| `Dockerfile` | Application container image definition |
| `compose.yaml` | Local multi-container environment |
| `requirements.txt` | Python dependencies |
| `pyproject.toml` | Ruff configuration |

---

## 5. Local Development

### Prerequisites

Before running the project locally, make sure you have:

- Git
- Docker
- Docker Compose

### 5.1. Clone the Repository

```bash
git clone https://github.com/ccullquicondo98/demo-devops-python.git
cd demo-devops-python
```

### 5.2. Configure Environment Variables

Create a `.env` file in the project root:

```env
DJANGO_SECRET_KEY=<YOUR_DJANGO_SECRET_KEY>
DJANGO_DEBUG=True
DJANGO_ALLOWED_HOSTS=localhost,127.0.0.1

DB_NAME=demo_db
DB_USER=dbuser
DB_PASSWORD=<YOUR_DATABASE_PASSWORD>
DB_HOST=db
DB_PORT=5432
DB_SSLMODE=prefer
```

> **Security:** The `.env` file contains sensitive configuration and must not be committed to Git.

### 5.3. Build and Start the Containers

```bash
docker compose build
docker compose up -d
```

Docker Compose starts two services:

| Service | Description | Port |
|---|---|---|
| `web` | Django REST API served by Gunicorn | `8000` |
| `db` | PostgreSQL database | `5432` (internal container network) |

The application waits for PostgreSQL to become healthy before starting. Database migrations are executed automatically during application startup.

### 5.4. Access the API

Once the containers are running, access the application at:

```text
http://localhost:8000/
```

The API is available under:

```text
http://localhost:8000/api/
```

### 5.5. Stop the Environment

```bash
docker compose down
```

To remove the PostgreSQL volume and its persisted data:

```bash
docker compose down -v
```

> **Warning:** The `-v` option permanently removes the local PostgreSQL data volume.

---

## 6. Testing and Code Quality

The project includes automated tests and static code analysis to validate application behavior and maintain code quality.

### 6.1. Unit Tests

Execute the Django test suite inside the running application container:

```bash
docker compose exec web python manage.py test
```

The tests validate the application's implemented functionality using the configured PostgreSQL database.

### 6.2. Static Code Analysis

The project uses **Ruff** to identify code quality issues.

Install Ruff if necessary:

```bash
pip install ruff
```

Run the analysis:

```bash
ruff check .
```

### 6.3. Code Coverage

The CI/CD pipeline generates code coverage reports using Coverage.py.

The reports are generated in XML and HTML formats and are made available as pipeline artifacts.

---

## 7. Azure Infrastructure

The Azure infrastructure is defined using Terraform and is located in:

```text
infra/terraform/
```

### 7.1. Provisioned Resources

| Resource | Description |
|---|---|
| Resource Group | Logical container for Azure resources |
| Virtual Network | Private network for the solution |
| AKS Subnet | Dedicated subnet for Kubernetes nodes |
| PostgreSQL Subnet | Delegated subnet for PostgreSQL Flexible Server |
| Private DNS Zone | Private DNS resolution for PostgreSQL |
| Azure Kubernetes Service | Container orchestration platform |
| PostgreSQL Flexible Server | Managed relational database |
| Azure Key Vault | Secure application secret storage |
| Managed Identities | Identity-based access to Azure resources |
| Federated Identity Credential | Integrates AKS Workload Identity with Azure |

### 7.2. Network Design

The Terraform configuration defines the following network ranges:

| Component | Address Range |
|---|---|
| Virtual Network | `10.20.0.0/16` |
| AKS Subnet | `10.20.1.0/24` |
| PostgreSQL Subnet | `10.20.2.0/28` |
| AKS Pod CIDR | `10.244.0.0/16` |

PostgreSQL Flexible Server is configured with private network access, and public network access is disabled.

### 7.3. Terraform Configuration

The infrastructure configuration is organized into the following `.tf` files:

| File | Responsibility |
|---|---|
| `providers.tf` | Terraform and AzureRM provider configuration |
| `variables.tf` | Infrastructure input variables |
| `main.tf` | Common resource tags |
| `network.tf` | Resource Group, VNet, subnets, and private DNS |
| `aks.tf` | AKS cluster and managed identity |
| `postgresql.tf` | PostgreSQL Flexible Server and database |
| `keyvault-identity.tf` | Key Vault, application identity, and federated credentials |
| `outputs.tf` | Deployment outputs |

### 7.4. Deploying the Infrastructure

Navigate to the Terraform directory:

```bash
cd infra/terraform
```

Initialize Terraform:

```bash
terraform init
```

Validate the configuration:

```bash
terraform validate
```

Review the infrastructure plan:

```bash
terraform plan
```

Provision the infrastructure:

```bash
terraform apply
```

Terraform requires the PostgreSQL server name and administrator credentials to be provided through the appropriate input variables.


### 7.5. Terraform Outputs

After a successful deployment, Terraform exposes information such as:

- Resource Group name.
- Virtual Network ID.
- AKS cluster name.
- AKS managed identity principal ID.
- PostgreSQL server name and private FQDN.
- PostgreSQL database name.
- Key Vault name and URI.
- Application managed identity client ID.

---

## 8. Kubernetes Deployment

The Kubernetes configuration is located in:

```text
k8s/base/
```

The application is deployed in the `demo-app` namespace.

### 8.1. Kubernetes Resources

| Resource | Purpose |
|---|---|
| Namespace | Isolates application resources |
| ServiceAccount | Enables application identity integration |
| SecretProviderClass | Connects Kubernetes with Azure Key Vault through the CSI driver |
| ConfigMap | Stores non-sensitive application configuration |
| Migration Job | Executes Django database migrations |
| Deployment | Runs the Django application pods |
| Service | Exposes the application internally |
| Ingress | Routes incoming HTTP traffic to the application |
| HorizontalPodAutoscaler | Adjusts application replicas based on CPU utilization |

### 8.2. Deployment Configuration

The Kubernetes Deployment defines:

| Parameter | Configuration |
|---|---|
| Namespace | `demo-app` |
| Deployment | `demo-api` |
| Initial replicas | 2 |
| Container port | 8000 |
| Image registry | GitHub Container Registry |
| Startup probe | `/health/` |
| Liveness probe | `/health/` |
| Readiness probe | `/ready/` |

The application also defines CPU and memory requests and limits to manage container resource consumption.

### 8.3. Horizontal Pod Autoscaling

The HorizontalPodAutoscaler is configured as follows:

| Parameter | Value |
|---|---|
| Minimum replicas | 2 |
| Maximum replicas | 3 |
| CPU utilization target | 80% |
| Scale-down stabilization | 120 seconds |

### 8.4. Secrets Management

Application secrets are stored in Azure Key Vault rather than directly in Kubernetes configuration files.

The `SecretProviderClass` retrieves:

- `DB-PASSWORD`
- `DJANGO-SECRET-KEY`

Azure Workload Identity enables the application to authenticate against Azure services using a federated identity associated with its Kubernetes ServiceAccount.

---

## 9. CI/CD Pipeline

The CI/CD workflow is defined in:

```text
.github/workflows/pipeline.yml
```

The pipeline automates application validation, testing, code quality analysis, container image creation, security scanning, and Kubernetes deployment.

### 9.1. Pipeline Overview

```mermaid
flowchart TD
    A[Code Push / Pull Request] --> B[Code Build]
    B --> C[Unit Tests]
    C --> D[Static Code Analysis]
    D --> E[Code Coverage]
    E --> F[Docker Build and Push]
    F --> G[Vulnerability Scan]
    G --> H[Approval]
    H --> I[Deploy to AKS]
```

### 9.2. Pipeline Stages

| # | Stage | Description |
|---|---|---|
| 1 | Code Build | Installs Python dependencies, compiles Python files, and validates Django configuration |
| 2 | Unit Tests | Executes Django tests using a PostgreSQL service |
| 3 | Static Code Analysis | Runs Ruff to identify code quality issues |
| 4 | Code Coverage | Generates XML and HTML test coverage reports |
| 5 | Docker Build & Push | Builds the application image and publishes it to GHCR |
| 6 | Vulnerability Scan | Scans the Docker image using Trivy |
| 7 | Approval | Uses a GitHub Environment for deployment approval |
| 8 | Deploy to AKS | Applies Kubernetes resources and updates the application |

### 9.3. Container Image Publishing

Docker images are published to GitHub Container Registry:

```text
ghcr.io/<GITHUB_OWNER>/demo-api
```

The pipeline generates tags based on:

- Branch name.
- Short commit SHA.
- `latest` for the default branch.

### 9.4. Vulnerability Scanning

Trivy analyzes the container image for operating system and library vulnerabilities.

The current configuration focuses on:

- Critical vulnerabilities.
- High vulnerabilities.
- Operating system packages.
- Application dependencies.

The scanner is configured with `exit-code: '0'`. Consequently, detected vulnerabilities are reported but do not block the pipeline.

### 9.5. Deployment Workflow

The deployment job performs the following operations:

1. Configures the AKS context using the `AKS_KUBECONFIG` GitHub secret.
2. Creates or updates the application namespace.
3. Applies the ServiceAccount, SecretProviderClass, and ConfigMap.
4. Executes database migrations through a Kubernetes Job.
5. Updates the Django Deployment with the generated Docker image tag.
6. Waits for the application rollout to complete.
7. Applies the Service and Ingress resources.
8. Configures the HorizontalPodAutoscaler.
9. Validates the deployed Kubernetes resources.

### 9.6. Pipeline Trigger Conditions

The workflow is triggered by:

- Pushes to `main`.
- Pushes to `feat/postgresql-docker`.
- Pull requests targeting `main`.

**Deployment condition:** The manual approval and AKS deployment jobs execute only on pushes to `main` or `feat/postgresql-docker`. Both jobs require approval before proceeding with the deployment.

Pull requests targeting `main` execute the validation and build stages, but do not trigger manual approval or AKS deployment.

**Vulnerability scan:** The Trivy vulnerability scan is skipped for pull request events and runs only on pushes to the configured branches.

### 9.7. GitHub Actions Secrets

The workflow references the following repository secrets:

| Secret | Purpose |
|---|---|
| `DJANGO_SECRET_KEY` | Django application secret |
| `DJANGO_ALLOWED_HOSTS` | Allowed Django hosts |
| `DB_NAME` | Database name |
| `DB_USER` | Database username |
| `DB_PASSWORD` | Database password |
| `DB_HOST` | Database hostname |
| `DB_PORT` | Database port |
| `AKS_KUBECONFIG` | AKS authentication configuration |

Sensitive values must be configured through GitHub Actions Secrets and must never be hardcoded in the workflow.

---

## 10. Deployment and Validation

The solution was successfully provisioned and validated in Microsoft Azure during the challenge.

The validation process included:

- Successful Terraform infrastructure provisioning.
- Verification of the deployed Azure resources.
- Successful execution of the GitHub Actions pipeline.
- Docker image publication to GitHub Container Registry.
- Successful application deployment to AKS.
- API accessibility through the public IP address exposed by the Azure application routing configuration.

### 10.1. Evidence Repository

Supporting evidence is organized in the following directory:

```text
Evidencias/
```

The evidence set includes:

| Evidence | Description |
|---|---|
| API Browser Validation | Demonstrates API accessibility through the Azure public IP |
| Azure Resources | Shows the resources provisioned in the Azure environment |
| Terraform Plan | Captures the Terraform execution plan |
| Terraform Apply | Captures the successful Terraform provisioning process |
| GitHub Actions Pipeline | Shows the successful CI/CD pipeline execution |

> **Infrastructure lifecycle:** The Azure resources were intentionally destroyed after successful validation to prevent additional cloud charges. The environment is therefore not currently active. The evidence files document the deployment and validation performed during the challenge.

---

## 11. Considerations and Future Improvements

The project provides a foundation for further improvements in automation, security, reliability, and operational maturity.

Potential enhancements include:

- Upgrade Django and application dependencies to supported, patched versions.
- Review and remediate vulnerabilities reported by Trivy.
- Introduce vulnerability thresholds that can block deployments.
- Increase automated test coverage.
- Implement separate development, staging, and production environments.
- Configure a remote Terraform backend with state locking.
- Integrate centralized logging, monitoring, and alerting.
- Improve deployment branch conditions and approval policies.
- Implement additional application health and availability checks.

---

<p align="center">
  <strong>Built with Python, Django, PostgreSQL, Docker, Terraform, Microsoft Azure, AKS, and GitHub Actions.</strong>
</p>
