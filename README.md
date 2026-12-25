# Task Manager — Cloud-Native DevOps Project

A full-stack Task Manager application deployed on **AWS EKS** using Infrastructure as Code, containerization, CI/CD automation, and GitOps.

This project demonstrates an end-to-end DevOps workflow using **Terraform, Docker, GitHub Actions, Amazon ECR, Kubernetes, Helm, and Argo CD**.

## Architecture

```mermaid
flowchart TB
    DEV["Developer"] --> GIT["GitHub Repository"]

    subgraph CICD["01 — CI/CD Pipeline"]
        GIT --> CI["GitHub Actions CI"]
        CI --> CHECK["Backend Dependency Check<br/>Frontend Build"]
        CHECK --> CD["GitHub Actions CD"]
        CD --> OIDC["AWS IAM — OIDC Authentication"]
        OIDC --> BUILD["Build & Push Docker Images"]
        BUILD --> ECR["Amazon ECR"]
        CD --> UPDATE["Update Helm Image Tags<br/>Commit to GitHub"]
    end

    subgraph INFRA["02 — AWS Infrastructure · Terraform"]
        TF["Terraform"] --> VPC["Amazon VPC"]
        VPC --> SUB["Public & Private Subnets"]
        SUB --> NAT["NAT Gateway"]
        SUB --> EKS["Amazon EKS Cluster"]
        TF --> ECR
    end

    subgraph GITOPS["03 — GitOps · Argo CD"]
        UPDATE --> HELM["Helm Chart<br/>values.yaml"]
        HELM --> ARGO["Argo CD"]
        ARGO --> SYNC["Automated Sync & Self-Heal"]
    end

    subgraph RUNTIME["04 — Application Runtime · Kubernetes"]
        SYNC --> FRONT["React Frontend<br/>NGINX"]
        SYNC --> BACK["FastAPI Backend"]
        SYNC --> DB["PostgreSQL StatefulSet"]
        FRONT -->|" /api requests "| BACK
        BACK --> DB
        DB --> PVC["EBS gp3 Persistent Volume"]
    end

    ECR -->|"Pull container images"| FRONT
    ECR -->|"Pull container images"| BACK
    EKS --> SYNC
    USER["User"] -->|"kubectl port-forward"| FRONT

    classDef github fill:#24292e,color:#fff,stroke:#24292e
    classDef aws fill:#ff9900,color:#111,stroke:#cc7a00
    classDef k8s fill:#326ce5,color:#fff,stroke:#2456b5
    classDef gitops fill:#ef7b4d,color:#fff,stroke:#c65c36

    class GIT,CI,CD,UPDATE github
    class OIDC,ECR,TF,VPC,SUB,NAT,EKS aws
    class FRONT,BACK,DB,PVC,SYNC k8s
    class HELM,ARGO gitops
```

## Project Highlights

- **Infrastructure as Code:** AWS infrastructure provisioned using Terraform.
- **Containerization:** Backend and frontend packaged as Docker images.
- **Continuous Integration:** GitHub Actions validates backend dependencies and builds the frontend.
- **Continuous Delivery:** GitHub Actions builds and pushes images to Amazon ECR.
- **Secure AWS Authentication:** GitHub Actions assumes an AWS IAM role using OpenID Connect (OIDC).
- **GitOps Deployment:** Argo CD monitors the Git repository and synchronizes Kubernetes resources.
- **Container Orchestration:** Application runs on Amazon EKS.
- **Persistent Storage:** PostgreSQL data is stored using an EBS gp3 persistent volume.

## Technology Stack

| Category | Technologies |
|---|---|
| Frontend | React, Vite, NGINX |
| Backend | Python, FastAPI |
| Database | PostgreSQL |
| Containers | Docker |
| CI/CD | GitHub Actions |
| Container Registry | Amazon ECR |
| Cloud | AWS |
| Infrastructure as Code | Terraform |
| Orchestration | Kubernetes, Amazon EKS |
| Package Management | Helm |
| GitOps | Argo CD |
| Storage | Amazon EBS gp3 |

## Repository Structure

```text
Task-FastAPI/
├── .github/
│   └── workflows/
│       ├── ci.yml
│       └── cd.yml
├── Backend/
├── Frontend/
├── helm/
│   └── taskmanager/
│       ├── Chart.yaml
│       ├── values.yaml
│       ├── application.yaml
│       └── templates/
├── terraform/
│   ├── versions.tf
│   ├── providers.tf
│   ├── variables.tf
│   ├── terraform.tfvars
│   ├── vpc.tf
│   ├── ecr.tf
│   ├── eks.tf
│   └── outputs.tf
├── docker-compose.yml
└── README.md
```

**Directory Overview**

| Directory | Purpose |
|---|---|
| `Backend/` | FastAPI backend application |
| `Frontend/` | React frontend application |
| `.github/workflows/` | CI and CD automation |
| `terraform/` | AWS infrastructure provisioning |
| `helm/taskmanager/` | Helm chart and Argo CD configuration |

## Phase 03 — Application Overview & Local Setup

### 3.1 Application Overview

Task Manager is a full-stack web application designed to manage tasks and employees.

**Core Features**

- Create, view, update, and delete tasks.
- Create and manage employees.
- Onboard employees.
- Assign tasks to onboarded employees.
- Manage task priorities: Low, Medium, High.
- Track task statuses: Pending, In Progress, Completed.

### 3.2 Application Architecture

The application consists of three main components:

| Component | Technology | Responsibility |
|---|---|---|
| Frontend | React, Vite, Tailwind CSS | User interface |
| Backend | Python, FastAPI | REST API and business logic |
| Database | PostgreSQL | Persistent application data |

**Application Request Flow**

```text
User
  |
  v
React Frontend
  |
  | HTTP API Requests
  v
FastAPI Backend
  |
  | SQLAlchemy ORM
  v
PostgreSQL Database
```

### 3.3 Prerequisites

Install the following tools before running the application locally.

| Requirement | Version |
|---|---|
| Python | 3.8+ |
| Node.js | 16+ |
| PostgreSQL | 12+ |
| Git | Installed |

### 3.4 Clone the Repository

```bash
git clone https://github.com/soumyaranjan-dev57/Task-FastAPI.git

cd Task-FastAPI
```

### 3.5 Configure PostgreSQL Database

Create the application database:

```sql
CREATE DATABASE taskmanager;
```

Configure the database connection in `Backend/.env`:

```env
DATABASE_URL=postgresql://postgres:<YOUR_PASSWORD>@localhost:5432/taskmanager
```

Replace `<YOUR_PASSWORD>` with your local PostgreSQL password.

**Important:** Never commit `.env` files or database credentials to GitHub.

### 3.6 Install Backend Dependencies

```bash
cd Backend

python -m venv venv
```

Activate the virtual environment:

**Linux / WSL:**

```bash
source venv/bin/activate
```

**Windows:**

```powershell
venv\Scripts\activate
```

Install Python dependencies:

```bash
pip install -r requirements.txt
```

### 3.7 Install Frontend Dependencies

Open another terminal from the project root:

```bash
cd Frontend

npm install
```

### 3.8 Run the Application

**Terminal 1 — Backend**

```bash
cd Backend

python main.py
```

**Terminal 2 — Frontend**

```bash
cd Frontend

npm run dev
```

### 3.9 Access the Application

| Component | Local URL |
|---|---|
| Frontend | http://localhost:5173 |
| Backend API | http://localhost:8000 |
| API Documentation | http://localhost:8000/docs |

### 3.10 API Endpoints

**Employee APIs**

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/employees` | List employees |
| POST | `/api/employees` | Create employee |
| GET | `/api/employees/{id}` | Get employee |
| PUT | `/api/employees/{id}` | Update employee |
| DELETE | `/api/employees/{id}` | Delete employee |
| POST | `/api/employees/{id}/onboard` | Onboard employee |

**Task APIs**

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/tasks` | List tasks |
| POST | `/api/tasks` | Create task |
| GET | `/api/tasks/{id}` | Get task |
| PUT | `/api/tasks/{id}` | Update task |
| DELETE | `/api/tasks/{id}` | Delete task |
| POST | `/api/tasks/{id}/assign` | Assign task |

## Phase 03 — Application Overview & Local Setup

### 3.1 Application Overview

Task Manager is a full-stack web application designed to manage tasks and employees.

**Core Features**

- Create, view, update, and delete tasks.
- Create and manage employees.
- Onboard employees.
- Assign tasks to onboarded employees.
- Manage task priorities: Low, Medium, High.
- Track task statuses: Pending, In Progress, Completed.

### 3.2 Application Architecture

The application consists of three main components:

| Component | Technology | Responsibility |
|---|---|---|
| Frontend | React, Vite, Tailwind CSS | User interface |
| Backend | Python, FastAPI | REST API and business logic |
| Database | PostgreSQL | Persistent application data |

**Application Request Flow**

```text
User
  |
  v
React Frontend
  |
  | HTTP API Requests
  v
FastAPI Backend
  |
  | SQLAlchemy ORM
  v
PostgreSQL Database
```

### 3.3 Prerequisites

Install the following tools before running the application locally.

| Requirement | Version |
|---|---|
| Python | 3.8+ |
| Node.js | 16+ |
| PostgreSQL | 12+ |
| Git | Installed |

### 3.4 Clone the Repository

```bash
git clone https://github.com/soumyaranjan-dev57/Task-FastAPI.git

cd Task-FastAPI
```

### 3.5 Configure PostgreSQL Database

Create the application database:

```sql
CREATE DATABASE taskmanager;
```

Configure the database connection in `Backend/.env`:

```env
DATABASE_URL=postgresql://postgres:<YOUR_PASSWORD>@localhost:5432/taskmanager
```

Replace `<YOUR_PASSWORD>` with your local PostgreSQL password.

**Important:** Never commit `.env` files or database credentials to GitHub.

### 3.6 Install Backend Dependencies

```bash
cd Backend

python -m venv venv
```

Activate the virtual environment:

**Linux / WSL:**

```bash
source venv/bin/activate
```

**Windows:**

```powershell
venv\Scripts\activate
```

Install Python dependencies:

```bash
pip install -r requirements.txt
```

### 3.7 Install Frontend Dependencies

Open another terminal from the project root:

```bash
cd Frontend

npm install
```

### 3.8 Run the Application

**Terminal 1 — Backend**

```bash
cd Backend

python main.py
```

**Terminal 2 — Frontend**

```bash
cd Frontend

npm run dev
```

### 3.9 Access the Application

| Component | Local URL |
|---|---|
| Frontend | http://localhost:5173 |
| Backend API | http://localhost:8000 |
| API Documentation | http://localhost:8000/docs |

### 3.10 API Endpoints

**Employee APIs**

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/employees` | List employees |
| POST | `/api/employees` | Create employee |
| GET | `/api/employees/{id}` | Get employee |
| PUT | `/api/employees/{id}` | Update employee |
| DELETE | `/api/employees/{id}` | Delete employee |
| POST | `/api/employees/{id}/onboard` | Onboard employee |

**Task APIs**

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/tasks` | List tasks |
| POST | `/api/tasks` | Create task |
| GET | `/api/tasks/{id}` | Get task |
| PUT | `/api/tasks/{id}` | Update task |
| DELETE | `/api/tasks/{id}` | Delete task |
| POST | `/api/tasks/{id}/assign` | Assign task |

## Phase 03 — Application Overview & Local Setup

### 3.1 Application Overview

Task Manager is a full-stack web application designed to manage tasks and employees.

**Core Features**

- Create, view, update, and delete tasks.
- Create and manage employees.
- Onboard employees.
- Assign tasks to onboarded employees.
- Manage task priorities: Low, Medium, High.
- Track task statuses: Pending, In Progress, Completed.

### 3.2 Application Architecture

The application consists of three main components:

| Component | Technology | Responsibility |
|---|---|---|
| Frontend | React, Vite, Tailwind CSS | User interface |
| Backend | Python, FastAPI | REST API and business logic |
| Database | PostgreSQL | Persistent application data |

**Application Request Flow**

```text
User
  |
  v
React Frontend
  |
  | HTTP API Requests
  v
FastAPI Backend
  |
  | SQLAlchemy ORM
  v
PostgreSQL Database
```

### 3.3 Prerequisites

Install the following tools before running the application locally.

| Requirement | Version |
|---|---|
| Python | 3.8+ |
| Node.js | 16+ |
| PostgreSQL | 12+ |
| Git | Installed |

### 3.4 Clone the Repository

```bash
git clone https://github.com/soumyaranjan-dev57/Task-FastAPI.git

cd Task-FastAPI
```

### 3.5 Configure PostgreSQL Database

Create the application database:

```sql
CREATE DATABASE taskmanager;
```

Configure the database connection in `Backend/.env`:

```env
DATABASE_URL=postgresql://postgres:<YOUR_PASSWORD>@localhost:5432/taskmanager
```

Replace `<YOUR_PASSWORD>` with your local PostgreSQL password.

**Important:** Never commit `.env` files or database credentials to GitHub.

### 3.6 Install Backend Dependencies

```bash
cd Backend

python -m venv venv
```

Activate the virtual environment:

**Linux / WSL:**

```bash
source venv/bin/activate
```

**Windows:**

```powershell
venv\Scripts\activate
```

Install Python dependencies:

```bash
pip install -r requirements.txt
```

### 3.7 Install Frontend Dependencies

Open another terminal from the project root:

```bash
cd Frontend

npm install
```

### 3.8 Run the Application

**Terminal 1 — Backend**

```bash
cd Backend

python main.py
```

**Terminal 2 — Frontend**

```bash
cd Frontend

npm run dev
```

### 3.9 Access the Application

| Component | Local URL |
|---|---|
| Frontend | http://localhost:5173 |
| Backend API | http://localhost:8000 |
| API Documentation | http://localhost:8000/docs |

### 3.10 API Endpoints

**Employee APIs**

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/employees` | List employees |
| POST | `/api/employees` | Create employee |
| GET | `/api/employees/{id}` | Get employee |
| PUT | `/api/employees/{id}` | Update employee |
| DELETE | `/api/employees/{id}` | Delete employee |
| POST | `/api/employees/{id}/onboard` | Onboard employee |

**Task APIs**

| Method | Endpoint | Description |
|---|---|---|
| GET | `/api/tasks` | List tasks |
| POST | `/api/tasks` | Create task |
| GET | `/api/tasks/{id}` | Get task |
| PUT | `/api/tasks/{id}` | Update task |
| DELETE | `/api/tasks/{id}` | Delete task |
| POST | `/api/tasks/{id}/assign` | Assign task |

## Phase 03 — Application Overview & Local Setup

### 3.1 Application Overview

Task Manager is a full-stack web application designed to manage tasks and employees.

**Core Features**
- Create, view, update, and delete tasks.
- Create and manage employees.
- Onboard employees.
- Assign tasks to employees.
- Manage task priorities: Low, Medium, High.
- Track task statuses: Pending, In Progress, Completed.

### 3.2 Application Architecture

The application consists of three main components:

| Component | Technology | Responsibility |
|---|---|---|
| Frontend | React, Vite, Tailwind CSS | User interface |
| Backend | Python, FastAPI | REST API and business logic |
| Database | PostgreSQL | Persistent application data |

**Application Request Flow**

```text
User
  |
  v
React Frontend
  |
  | HTTP API Requests
  v
FastAPI Backend
  |
  | SQLAlchemy ORM
  v
PostgreSQL Database

## Important Note
This project uses AWS resources that may incur charges. The infrastructure is intended for demonstration and should be destroyed after verification to avoid unnecessary ongoing costs.
