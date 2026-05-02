# DevOps Implementation: Java Spring Boot + React on AWS EKS

This project demonstrates an end-to-end DevOps implementation for deploying a Java Spring Boot backend and React frontend application on AWS using modern cloud-native tools and best practices.

It showcases Infrastructure as Code (IaC), CI/CD pipelines, containerization, Kubernetes orchestration, and GitOps-based deployment.

---

##  Overview

This solution is designed to achieve:

- Scalable cloud infrastructure
- Automated deployments
- Secure application architecture
- Multi-environment support (dev & production)

---

##  Architecture
User → React Frontend → Spring Boot Backend → Kubernetes (EKS)
↓
ArgoCD (GitOps Deployment)
↓
AWS Infrastructure (Terraform)


---

##  Core Components

- **AWS** → Cloud infrastructure
- **Terraform** → Infrastructure provisioning (VPC, EKS, RDS, S3, DynamoDB)
- **Docker** → Containerization of applications
- **Kubernetes (EKS)** → Application orchestration
- **ArgoCD** → GitOps continuous deployment
- **GitLab CI/CD** → Automated pipelines

---

## Key Features

- Infrastructure provisioning using Terraform modules
- Kubernetes cluster deployment using AWS EKS
- GitOps-based deployment with ArgoCD
- CI/CD pipelines for frontend and backend services
- Secure database integration using RDS (PostgreSQL)
- Centralized state management with S3 and DynamoDB
- Multi-environment deployment (dev & prod)

---

## Project Structure
eks-terraform/
├── accounts/
├── argocd/
├── eks/
├── k8s/
├── vpc/
├── backend.tf
├── main.tf


---

##  Implementation Highlights

### Infrastructure Provisioning
- Created modular Terraform configurations for:
  - VPC (subnets, routing, NAT gateway)
  - EKS cluster
  - RDS (PostgreSQL)
  - S3 (state storage)
  - DynamoDB (state locking)

---

### CI/CD Pipeline
- Implemented GitLab CI/CD pipelines:
  - Separate pipelines for frontend and backend
  - Parent-child pipeline strategy
  - Automated build, test, and Docker image push

---

### Containerization
- Dockerized both applications:
  - Backend (Spring Boot)
  - Frontend (React)
- Images stored in container registry

---

### Kubernetes Deployment
- Deployed applications to EKS cluster
- Managed environments using Kubernetes manifests
- Used ArgoCD for GitOps-based deployments

---

### Database Integration
- Provisioned RDS PostgreSQL via Terraform
- Secured credentials using CI/CD variables and Kubernetes secrets

---

## Security Considerations

- Used Kubernetes Secrets for sensitive data
- Restricted RDS access via security groups
- Deployed workloads in private subnets
- Controlled network access using VPC configurations

---

##  Scalability & Performance

- Configured Kubernetes replicas for scaling
- Designed infrastructure for high availability
- Optimized resource usage with appropriate instance types

---

##  Cost Optimization

- Used cost-effective AWS instance types (t3 family)
- Applied minimal configurations for development environments
- Leveraged managed services to reduce operational overhead

---

##  Deployment Workflow

1. Provision infrastructure using Terraform
2. Build and push Docker images via CI/CD pipelines
3. Deploy applications using ArgoCD
4. Monitor deployments via Kubernetes and ArgoCD dashboards

---

##  Future Improvements

- Add monitoring (Prometheus + Grafana)
- Implement CI/CD using GitHub Actions
- Add security scanning and policy enforcement
- Improve Helm-based deployments

---

##  Related Repositories

- Infrastructure & Deployment:
  https://gitlab.com/dev5820049/java-react-app-assessment

- Application Source Code:
  https://gitlab.com/dev5820049/spring-boot-react-example

---

