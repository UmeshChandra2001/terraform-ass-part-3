# Flask + Express Deployment using Terraform on AWS ECS Fargate

## Services Used

- AWS ECR
- AWS ECS Fargate
- AWS VPC
- AWS ALB
- Terraform
- Docker

---

## Architecture

User → ALB → ECS Services → Containers

- `/` → Express Frontend
- `/api/*` → Flask Backend

---

## Prerequisites

- AWS CLI
- Terraform
- Docker

---

## Configure AWS

```bash
aws configure
```

---

## Initialize Terraform

```bash
cd terraform

terraform init

terraform apply -auto-approve
```

---

## Build Docker Images

### Flask

```bash
cd flask-backend

docker build -t flask-backend .

docker tag flask-backend:latest <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/flask-backend:latest

docker push <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/flask-backend:latest
```

### Express

```bash
cd express-frontend

docker build -t express-frontend .

docker tag express-frontend:latest <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/express-frontend:latest

docker push <ACCOUNT_ID>.dkr.ecr.ap-south-1.amazonaws.com/express-frontend:latest
```

---

## Redeploy ECS Services

```bash
aws ecs update-service \
--cluster main-cluster \
--service flask-service \
--force-new-deployment \
--region ap-south-1
```

```bash
aws ecs update-service \
--cluster main-cluster \
--service express-service \
--force-new-deployment \
--region ap-south-1
```

---

## Access Application

Frontend:

```text
http://ALB_DNS_NAME/
```

Backend:

```text
http://ALB_DNS_NAME/api/
```

---

## Terraform Best Practices Used

- variables.tf
- outputs.tf
- Remote S3 Backend
- Modular resource separation
- Security Groups
- ECS Fargate
