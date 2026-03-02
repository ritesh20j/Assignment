# 📘 README

## 🚀 Overview

This Terraform project provisions AWS infrastructure for a containerized application using:

* VPC (public + private subnets)
* EKS cluster
* Managed node group (2 nodes)
* ECR repository
* S3 remote backend (with DynamoDB locking)
* IAM roles (least privilege)

---

# 🏗 Architecture Decisions

### 1️⃣ Modular Design

* Separate modules for VPC, EKS, and ECR
* Improves reusability, maintainability, and scalability

### 2️⃣ Network Design

* 2 public subnets (for ALB/NAT)
* 2 private subnets (for worker nodes)
* Multi-AZ for high availability

### 3️⃣ Managed EKS

* AWS-managed control plane
* Reduced operational overhead
* High availability by default

### 4️⃣ Managed Node Group

* 2 `t3.medium` instances
* Auto scaling enabled
* Rolling updates configured

### 5️⃣ Remote State (S3 + DynamoDB)

* Centralized state management
* State locking prevents conflicts
* Enables team collaboration

---

# 🔐 Security Considerations

* Least privilege IAM roles for cluster and nodes
* Worker nodes in private subnets (no public exposure)
* ECR image scanning enabled
* Encrypted S3 backend
* State locking via DynamoDB
* Network segmentation between public and private layers

---

# 📈 Scalability

* Node group supports scaling
* Multi-AZ deployment
* Additional node groups can be added (spot, prod, etc.)

---

# 🛠 Deployment

```bash
terraform init
terraform plan
terraform apply
```

---
