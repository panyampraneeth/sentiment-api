# AI Sentiment Analysis API

A production-grade Python microservice designed to demonstrate modern DevOps practices, including Containerization, CI/CD, and Infrastructure as Code.

## 🚀 Sprint 1: Foundation & Containerization
**Goal:** Establish a reliable, reproducible local development environment.

### Key Achievements
- **Microservice Architecture:** Built a lightweight REST API using Flask.
- **Reliability:** Implemented a `/health` endpoint for automated uptime monitoring.
- **Containerization:** Dockerized the application using `python:3.10-slim` to ensure consistency across environments.
- **Optimization:** Utilized Docker Layer Caching to reduce build times.

### 🛠️ Tech Stack
- **Language:** Python 3.10
- **Framework:** Flask
- **Container:** Docker Desktop
- **Version Control:** Git

### 💻 How to Run Locally

**1. Clone the Repo**
```bash
git clone [https://github.com/YOUR_USERNAME/sentiment-api.git](https://github.com/YOUR_USERNAME/sentiment-api.git)
cd sentiment-api

# Build the image
docker build -t sentiment-api:v1 .

# Run the container
docker run -d -p 5000:5000 sentiment-api:v1

## ☁️ Sprint 2: Cloud Infrastructure (AWS & Terraform)
**Goal:** Provision a production-ready server using Infrastructure as Code (IaC).

### Key Achievements
- **Infrastructure as Code:** Used Terraform to provision an AWS EC2 instance (t2.micro).
- **Security:** Configured AWS Security Groups to strictly limit access to Ports 22 (SSH) and 5000 (API).
- **IAM Best Practices:** Utilized a dedicated IAM user with programmatic access keys, avoiding Root account usage.
- **Remote Deployment:** Manually deployed the Docker container to the remote Linux server.

### 🏗️ Infrastructure Architecture
- **Cloud Provider:** AWS (us-east-1)
- **Resource:** EC2 (Ubuntu 22.04 LTS)
- **Networking:** Custom Security Group (Ingress: TCP 22, 5000)
- **IaC Tool:** Terraform v1.x

### 🚀 How to Deploy (Infrastructure)

**1. Initialize Terraform**
```bash
cd infra
terraform init

## 🔄 Sprint 3: CI/CD Automation
**Goal:** Automate the build and deployment process to eliminate manual intervention.

### Key Achievements
- **GitHub Actions:** Built a pipeline that triggers on every push to the `main` branch.
- **Continuous Integration (CI):** Automated Docker build checks to ensure code integrity before deployment.
- **Continuous Deployment (CD):** Automated the deployment process using SSH to the AWS EC2 instance.
- **Secrets Management:** Secured sensitive credentials (SSH keys, Host IPs) using GitHub Secrets.

### 🛠️ Pipeline Architecture
1.  **Trigger:** Push to `main`.
2.  **Job 1: Build:** Check out code -> Build Docker Image.
3.  **Job 2: Deploy:** SSH into EC2 -> `git pull` -> Rebuild Image -> Restart Container.

## 🏁 Project Summary
This project demonstrates the full DevOps lifecycle:
1.  **Development:** Python/Flask API.
2.  **Containerization:** Docker & DockerHub.
3.  **Infrastructure:** AWS EC2 & Terraform (IaC).
4.  **Automation:** GitHub Actions (CI/CD).