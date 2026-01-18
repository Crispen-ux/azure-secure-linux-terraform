# Azure Secure Ubuntu Linux (Terraform)

This repository deploys a secure Ubuntu Linux environment on Azure using Terraform.  
It is designed to use **free-tier Azure resources only**, and follows best practices for security and modular design.

---

## ✅ What is deployed?

The Terraform code creates:

- Resource Group
- Virtual Network
- Frontend + Backend Subnets
- Network Security Groups
- **Ubuntu Linux VM (free tier B1s)**
- SSH key authentication (no passwords)

---

## 🔒 Security Features

- Uses **SSH key authentication**
- No password authentication
- Separate **frontend + backend subnets**
- Network Security Groups applied
- Uses **Ubuntu 22.04 LTS**

---

## 🧩 Architecture

# Azure Secure Ubuntu Linux (Terraform)

This repository deploys a secure Ubuntu Linux environment on Azure using Terraform.  
It is designed to use **free-tier Azure resources only**, and follows best practices for security and modular design.

---

## ✅ What is deployed?

The Terraform code creates:

- Resource Group
- Virtual Network
- Frontend + Backend Subnets
- Network Security Groups
- **Ubuntu Linux VM (free tier B1s)**
- SSH key authentication (no passwords)

---

## 🔒 Security Features

- Uses **SSH key authentication**
- No password authentication
- Separate **frontend + backend subnets**
- Network Security Groups applied
- Uses **Ubuntu 22.04 LTS**

---

## 🧩 Architecture
Resource Group
├─ VNet (10.0.0.0/16)
│ ├─ Subnet Frontend (10.0.1.0/24)
│ ├─ Subnet Backend (10.0.2.0/24)
├─ NSG Frontend
├─ NSG Backend
└─ Ubuntu VM (Frontend subnet)
---

## 🖥️ Ubuntu VM Details

The Ubuntu VM deployed is:

- **OS:** Ubuntu 22.04 LTS
- **Size:** Standard_B1s (Free tier eligible)
- **Authentication:** SSH key only
- **Network:** Frontend subnet
- **Security:** NSG allows only SSH (22) from your IP

---

## 🔧 Prerequisites

- Azure account (free tier)
- Azure CLI installed
- Terraform installed
- SSH key pair created (`~/.ssh/id_rsa` + `id_rsa.pub`)
- Git installed

---

## 🚀 Deployment Steps

### 1. Login to Azure
```bash
az login

2. Set your subscription
az account set --subscription "<SUBSCRIPTION_ID>"

3. Initialize Terraform
terraform init

4. Plan
terraform plan

5. Apply
terraform apply

🧩 Terraform Modules

This project is modular:

modules/network → VNet + Subnets + NSGs

modules/vm → Ubuntu VM + NIC

🆓 Free Tier Confirmation

This project uses Azure Free Tier compatible resources:

Standard_B1s VM

Standard_LRS disk

Basic networking

❌ Destroy Resources (When done)
terraform destroy

🧾 Useful Commands
terraform fmt
terraform validate
terraform plan
terraform apply
terraform destroy
