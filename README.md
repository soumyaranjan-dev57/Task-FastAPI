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


## Phase 04 — Docker Containerization

### 4.1 Overview

Docker is used to package the Task Manager frontend and backend into independent container images.

This provides consistent application environments and simplifies deployment to Kubernetes.

### 4.2 Application Containers

| Component | Responsibility |
|---|---|
| Backend | Runs the FastAPI application |
| Frontend | Serves the React application through NGINX |
| Database | Runs PostgreSQL with persistent storage |

### 4.3 Docker Image Build

The CI/CD pipeline builds the backend and frontend Docker images independently.

The images are tagged using the Git commit SHA to maintain version traceability.

### 4.4 Container Registry

The application images are stored in Amazon Elastic Container Registry (ECR).

Repositories:

- `taskmanager-dev-backend`
- `taskmanager-dev-frontend`

### 4.5 Deployment Result

Both application images were successfully built and pushed to Amazon ECR through GitHub Actions.

---

## Phase 05 — AWS Infrastructure Provisioning with Terraform

### 5.1 Overview

Terraform is used to provision the AWS infrastructure required to host the Task Manager application.

The infrastructure is deployed in the AWS Mumbai region (`ap-south-1`).

### 5.2 Infrastructure Components

| AWS Resource | Purpose |
|---|---|
| Amazon VPC | Isolated network environment |
| Public Subnets | Public network infrastructure |
| Private Subnets | Kubernetes worker workloads |
| Internet Gateway | Internet connectivity for public subnets |
| NAT Gateway | Outbound internet access for private subnets |
| Amazon EKS | Managed Kubernetes cluster |
| Amazon ECR | Container image registry |
| IAM | Identity and access management |

### 5.3 Network Architecture

The project uses a custom VPC with CIDR:

`10.0.0.0/16`

| Subnet | CIDR |
|---|---|
| Public Subnet 1 | `10.0.1.0/24` |
| Public Subnet 2 | `10.0.2.0/24` |
| Private Subnet 1 | `10.0.11.0/24` |
| Private Subnet 2 | `10.0.12.0/24` |

The subnets are distributed across two Availability Zones.

A NAT Gateway provides outbound internet connectivity to resources in private subnets.

### 5.4 Terraform Project Structure

```text
terraform/
├── versions.tf
├── providers.tf
├── variables.tf
├── vpc.tf
├── ecr.tf
├── eks.tf
└── outputs.tf
```

Note: `terraform.tfvars` and Terraform state files are excluded from the public repository.

### 5.5 Terraform Deployment

Run these commands from the Terraform directory:

```bash
cd terraform
terraform init
terraform validate
terraform plan
terraform apply
```

Review the execution plan before approving infrastructure creation.

### 5.6 Infrastructure Verification

```bash
terraform output
```

### 5.7 Deployment Result

Terraform successfully provisioned the required AWS infrastructure.

---

## Phase 06 — Amazon EKS Cluster Configuration

### 6.1 Overview

Amazon Elastic Kubernetes Service (EKS) provides the managed Kubernetes environment for running the Task Manager application.

### 6.2 Cluster Configuration

| Configuration | Value |
|---|---|
| Cluster Name | `taskmanager-dev-eks` |
| AWS Region | `ap-south-1` |
| Kubernetes Version | `1.37` |
| Worker Node Type | `c7i-flex.large` |
| Desired Nodes | 2 |
| Minimum Nodes | 2 |
| Maximum Nodes | 3 |

The cluster uses private and public endpoint access with a restricted public CIDR allowlist.

### 6.3 Connect to EKS

Configure kubectl:

```bash
aws eks update-kubeconfig \
  --region ap-south-1 \
  --name taskmanager-dev-eks
```

Verify cluster connectivity:

```bash
kubectl get nodes
kubectl cluster-info
```

### 6.4 EBS CSI Driver

The AWS EBS CSI Driver is configured to enable Kubernetes persistent volumes backed by Amazon EBS.

The worker node IAM role is attached to the required EBS CSI driver policy.

### 6.5 Verification

```bash
kubectl get nodes
kubectl get pods -A
```

### 6.6 Deployment Result

The EKS cluster and two worker nodes were successfully configured.

---

## Phase 07 — Kubernetes Deployment with Helm

### 7.1 Overview

Helm is used to package and manage Kubernetes resources for the Task Manager application.

### 7.2 Helm Chart Structure

```text
helm/
└── taskmanager/
    ├── Chart.yaml
    ├── values.yaml
    ├── application.yaml
    └── templates/
        ├── backend.yaml
        ├── frontend.yaml
        ├── postgres.yaml
        └── storageclass.yaml
```

### 7.3 Kubernetes Components

| Component | Kubernetes Resource |
|---|---|
| Frontend | Deployment and ClusterIP Service |
| Backend | Deployment and ClusterIP Service |
| PostgreSQL | StatefulSet and Service |
| Database Storage | PersistentVolumeClaim |
| Storage Provisioning | gp3 StorageClass |

### 7.4 Database Configuration

PostgreSQL runs as a StatefulSet.

Database credentials are provided through a Kubernetes Secret.

Create the secret using the local environment file:

```bash
kubectl create secret generic postgres-secret \
  --from-env-file=.env \
  -n taskmanager
```

Never publish `.env` or Kubernetes Secret values.

### 7.5 Persistent Storage

PostgreSQL uses a 5 GiB Amazon EBS gp3 persistent volume.

The EBS CSI Driver provisions the volume dynamically through the Kubernetes StorageClass.

### 7.6 Verify Kubernetes Resources

```bash
kubectl get deployments -n taskmanager
kubectl get services -n taskmanager
kubectl get pods -n taskmanager
kubectl get pvc -n taskmanager
```

### 7.7 Deployment Result

The frontend, backend, and PostgreSQL workloads were deployed successfully to EKS.

---

## Phase 08 — Continuous Integration with GitHub Actions

### 8.1 Overview

GitHub Actions automates the Continuous Integration process.

The CI workflow is triggered by:

- Push to the `main` branch.
- Pull requests targeting `main`.
- Manual workflow dispatch.

### 8.2 CI Pipeline Stages

**Backend Check**

- Checkout repository.
- Set up Python 3.12.
- Install backend dependencies.

**Frontend Build**

- Checkout repository.
- Set up Node.js 22.
- Install dependencies using `npm ci`.
- Build the frontend using `npm run build`.

### 8.3 Workflow File

```text
.github/
└── workflows/
    └── ci.yml
```

### 8.4 Verification

1. Navigate to the GitHub Actions tab.
2. Select Task Manager CI.
3. Open the latest workflow run.
4. Verify both jobs completed successfully.

### 8.5 Result

The CI workflow successfully completed the backend dependency check and frontend production build.

---

## Phase 09 — Continuous Delivery with GitHub Actions

### 9.1 Overview

The CD pipeline automates Docker image building, publishing, and Helm configuration updates.

The workflow starts after successful completion of the Task Manager CI workflow or through manual dispatch.

### 9.2 CD Pipeline Stages

1. Checkout the repository.
2. Authenticate with AWS using GitHub OIDC.
3. Login to Amazon ECR.
4. Build the backend Docker image.
5. Build the frontend Docker image.
6. Push both images to ECR.
7. Update image tags in Helm `values.yaml`.
8. Commit and push the updated Helm configuration to GitHub.

### 9.3 Image Tagging Strategy

Docker images are tagged using the Git commit SHA.

This makes each deployment traceable to its source code revision.

### 9.4 Workflow File

```text
.github/
└── workflows/
    ├── ci.yml
    └── cd.yml
```

### 9.5 Verification

Navigate to GitHub Actions and verify:

- Successful AWS authentication.
- Successful Docker image builds.
- Successful ECR image pushes.
- Successful Helm values update.
- Successful Git commit and push.

### 9.6 Result

The CD workflow successfully built and published both application images and updated the Helm deployment configuration.

---

## Phase 10 — Secure AWS Authentication with OIDC

### 10.1 Overview

GitHub Actions uses OpenID Connect (OIDC) to authenticate with AWS without storing long-lived AWS access keys in GitHub Secrets.

### 10.2 Authentication Flow

```text
GitHub Actions
      |
      v
GitHub OIDC Provider
      |
      v
AWS IAM Role Trust Policy
      |
      v
Temporary AWS Credentials
      |
      v
Amazon ECR
```

### 10.3 IAM Configuration

The AWS IAM role is configured with:

- GitHub OIDC identity provider.
- Restricted audience condition.
- Repository and branch-specific subject condition.
- Permissions required to publish images to the two ECR repositories.

### 10.4 Security Benefits

- No long-lived AWS access keys stored in GitHub.
- Temporary credentials are used for workflow execution.
- IAM trust policy restricts which GitHub workflow can assume the role.
- ECR permissions are limited to the required repositories.

### 10.5 Result

GitHub Actions successfully authenticated with AWS using OIDC and published Docker images to Amazon ECR.

---

## Phase 11 — GitOps Continuous Deployment with Argo CD

### 11.1 Overview

Argo CD implements GitOps-based continuous deployment for the Task Manager application.

It monitors the Helm configuration stored in GitHub and synchronizes the desired application state with the Kubernetes cluster.

### 11.2 GitOps Workflow

```text
GitHub Repository
       |
       v
Helm Configuration
       |
       v
Argo CD
       |
       v
Kubernetes Cluster
       |
       v
Task Manager Application
```

### 11.3 Argo CD Application Configuration

Location:

```text
helm/taskmanager/application.yaml
```

The Argo CD Application is configured with:

- Repository: Task-FastAPI GitHub repository.
- Target revision: `main`.
- Application path: `helm/taskmanager`.
- Destination namespace: `taskmanager`.
- Automated synchronization.
- Pruning enabled.
- Self-healing enabled.
- Automatic namespace creation.

### 11.4 Verify Argo CD

```bash
kubectl get applications -n argocd
kubectl get application taskmanager -n argocd
```

Expected status:

```text
SYNC STATUS:   Synced
HEALTH STATUS: Healthy
```

### 11.5 Access Argo CD UI

Create a local port-forward:

```bash
kubectl port-forward svc/argocd-server -n argocd 8081:443
```

Open:

`https://localhost:8081`

Username: `admin`

Retrieve the initial password locally:

```bash
kubectl get secret argocd-initial-admin-secret \
  -n argocd \
  -o jsonpath="{.data.password}" | base64 -d
```

Do not publish or share the password.

### 11.6 Result

Argo CD successfully synchronized the application from GitHub and reported the application as Synced and Healthy.

---

## Phase 12 — Application Verification

### 12.1 Kubernetes Workload Verification

```bash
kubectl get pods -n taskmanager
kubectl get services -n taskmanager
kubectl get pvc -n taskmanager
kubectl get application taskmanager -n argocd
```

### 12.2 Application Access

The frontend is accessed locally using Kubernetes port forwarding.

Use the frontend Service name and port configured in the Helm chart.

Example:

```bash
kubectl port-forward svc/taskmanager-frontend \
  -n taskmanager 8080:80
```

Open:

`http://localhost:8080`

### 12.3 Functional Testing

The following application operations were verified:

- Create and view tasks.
- Update task information.
- Manage employee records.
- Verify task and employee data through the application interface.

### 12.4 Final Deployment Status

The final deployment verification confirmed:

- Argo CD application status: Synced.
- Argo CD health status: Healthy.
- Frontend pod: Running.
- Backend pod: Running.
- PostgreSQL pod: Running.
- Persistent volume: Configured.

---

## Phase 13 — Project Screenshots & Evidence

Screenshots demonstrate the actual project implementation and deployment results.

Suggested screenshot organization:

```text
docs/
└── screenshots/
    ├── github-actions-ci.png
    ├── github-actions-cd.png
    ├── argocd-application.png
    ├── kubernetes-workloads.png
    ├── persistent-storage.png
    └── taskmanager-application.png
```

### Evidence

| Screenshot | Description |
|---|---|
| GitHub Actions CI | Successful CI workflow |
| GitHub Actions CD | Successful image build and deployment configuration update |
| Argo CD | Application Synced and Healthy |
| Kubernetes | Running application pods |
| Persistent Storage | PostgreSQL PVC |
| Application UI | Working Task Manager frontend |

---

## Phase 14 — Infrastructure Cleanup

### 14.1 Why Cleanup Matters

AWS resources such as EKS clusters, EC2 worker nodes, NAT Gateways, and EBS volumes may incur ongoing charges.

The infrastructure should be destroyed after completing project verification.

### 14.2 Destroy Terraform Infrastructure

Navigate to the Terraform directory:

```bash
cd terraform
```

Review the destruction plan:

```bash
terraform plan -destroy
```

Destroy the infrastructure:

```bash
terraform destroy
```

Review and confirm the destruction when prompted.

### 14.3 Verify Cleanup

Verify that Terraform-managed infrastructure has been removed.

Also check the AWS Console for any remaining billable resources created during the project.

### 14.4 Important Notes

- Terraform state is required to manage infrastructure destruction.
- Keep the Terraform state file safe until cleanup is complete.
- Check for remaining EBS volumes, snapshots, NAT Gateways, and other billable resources.
- Do not delete the state file before infrastructure cleanup is verified.

---

## Project Conclusion

This project demonstrates an end-to-end DevOps implementation for a full-stack application.

It covers:

- Infrastructure provisioning using Terraform.
- AWS networking and Amazon EKS.
- Docker containerization.
- GitHub Actions CI/CD automation.
- Secure AWS authentication using OIDC.
- Amazon ECR image management.
- Kubernetes deployment using Helm.
- GitOps continuous deployment using Argo CD.
- Persistent database storage using Amazon EBS.

The project provides practical experience in automating application delivery and managing cloud-native workloads on AWS.


## Important Note
This project uses AWS resources that may incur charges. The infrastructure is intended for demonstration and should be destroyed after verification to avoid unnecessary ongoing costs.
