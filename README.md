# 🚀 AWS 3-Tier Architecture Deployment

![AWS](https://img.shields.io/badge/AWS-Cloud-orange)
![EC2](https://img.shields.io/badge/EC2-Compute-blue)
![RDS](https://img.shields.io/badge/RDS-MySQL-green)
![Route53](https://img.shields.io/badge/Route53-DNS-purple)
![Nginx](https://img.shields.io/badge/Nginx-Reverse%20Proxy-darkgreen)
![Tomcat](https://img.shields.io/badge/Apache-Tomcat-yellow)
![License](https://img.shields.io/badge/License-MIT-blue)

## 📖 Project Overview

This project demonstrates how to deploy a **secure and scalable 3-Tier Web Application** on **Amazon Web Services (AWS)**.

The infrastructure follows AWS best practices by separating the application into three different layers:

- **Presentation Layer (Public Subnet)**
- **Application Layer (Private Subnet)**
- **Database Layer (Private Subnet)**

The architecture ensures enhanced security by allowing external users to access only the Bastion (Jump) Server while keeping the Application and Database servers private.

---

# 🏗️ Architecture Diagram

> Place your architecture image inside the **Architecture/** folder.

```markdown
![Architecture](Architecture/architecture.png)
```

---

# 📌 Architecture

```
                    Client
                       │
                 Amazon Route53
                       │
                   Internet
                       │
               Internet Gateway
                       │
        ┌───────────────────────────┐
        │       Public Subnet        │
        │                            │
        │    Bastion (Jump Server)   │
        └──────────────┬─────────────┘
                       │ SSH / HTTP
                       │
        ┌──────────────▼─────────────┐
        │     Private App Subnet     │
        │                            │
        │   Apache Tomcat Server     │
        └──────────────┬─────────────┘
                       │ MySQL
                       │
        ┌──────────────▼─────────────┐
        │      Private DB Subnet     │
        │                            │
        │      Amazon RDS MySQL      │
        └────────────────────────────┘
```

---

# ☁️ AWS Services Used

- Amazon VPC
- Public Subnet
- Private Subnet
- Internet Gateway
- Route Tables
- Security Groups
- EC2
- Amazon RDS (MySQL)
- Amazon Route53
- Elastic IP
- Apache Tomcat
- Nginx
- SSH

---

# 📂 Project Structure

```
AWS-3Tier-Architecture
│
├── README.md
├── Architecture
│     └── architecture.png
│
├── Screenshots
│     ├── VPC.png
│     ├── EC2.png
│     ├── RDS.png
│     ├── Route53.png
│     └── Application.png
│
├── Scripts
│     ├── install_nginx.sh
│     ├── install_tomcat.sh
│     └── mysql_setup.sql
│
├── Terraform
│     ├── main.tf
│     ├── variables.tf
│     └── outputs.tf
│
└── Deployment-Steps
      ├── 01-VPC.md
      ├── 02-EC2.md
      ├── 03-RDS.md
      ├── 04-Nginx.md
      └── 05-Route53.md
```

---

# 🌐 Network Configuration

| Component | CIDR |
|------------|-------------|
| VPC | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Private App Subnet | 10.0.2.0/24 |
| Private DB Subnet | 10.0.3.0/24 |

---

# 🚀 Deployment Steps

## Step 1: Create VPC

- CIDR Block: **10.0.0.0/16**

---

## Step 2: Create Subnets

- Public Subnet
- Private Application Subnet
- Private Database Subnet

---

## Step 3: Create Internet Gateway

Attach Internet Gateway to the VPC.

---

## Step 4: Configure Route Tables

### Public Route Table

```
Destination      Target
0.0.0.0/0        Internet Gateway
```

### Private Route Table

```
Destination      Target
10.0.0.0/16      Local
```

---

## Step 5: Launch EC2 Instances

### Bastion Host

- Ubuntu Linux
- Public IP Enabled

Install

- Nginx
- SSH

---

### Application Server

- Ubuntu Linux
- Private IP Only

Install

- Java
- Apache Tomcat

Deploy your WAR file.

---

### Database Server

Amazon RDS MySQL

Configure

- Database
- Username
- Password

---

# 🔐 Security Groups

## Bastion Host

| Port | Purpose |
|------|----------|
|22|SSH|
|80|HTTP|
|443|HTTPS|

---

## Application Server

Allow traffic only from Bastion Host.

| Port | Purpose |
|------|----------|
|22|SSH|
|8080|Tomcat|

---

## Database

Allow traffic only from Application Server.

| Port | Purpose |
|------|----------|
|3306|MySQL|

---


# 🔄 Traffic Flow

```
Client


↓

Internet

↓

Internet Gateway

↓

Bastion Host (Public)

↓

Application Server (Private)

↓

Amazon RDS (Private)
```

---

# 🔒 Security Features

✔ Private Application Server

✔ Private Database

✔ Restricted Security Groups

✔ No Public IP for Database

✔ SSH Access through Bastion Host only

✔ Layered Network Architecture

---

# 📷 Screenshots

Add screenshots here.

Example

```
Screenshots/
    VPC.png
    EC2.png
    RDS.png
    Route53.png
    Application.png
```

---

# 🧪 Testing

✔ SSH into Bastion Host

✔ Connect to Application Server

✔ Verify Tomcat is running

✔ Verify MySQL Connectivity

✔ Access Application through Browser

---

# 💡 Future Enhancements

- Application Load Balancer (ALB)
- Auto Scaling Group
- HTTPS using ACM
- AWS WAF
- CloudFront
- Docker
- Kubernetes (Amazon EKS)
- Jenkins CI/CD Pipeline
- Terraform Infrastructure as Code
- Monitoring with CloudWatch

---

# 👩‍💻 Author

**Payal Kharat**

Aspiring DevOps & Cloud Engineer

Skills

- AWS
- Linux
- Docker
- Kubernetes
- Jenkins
- Terraform
- Git & GitHub
- Nginx
- Apache Tomcat
- MySQL

---

# ⭐ If you found this project useful

Give this repository a ⭐ on GitHub!
