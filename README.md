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