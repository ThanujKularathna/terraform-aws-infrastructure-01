# 🚀 Terraform AWS Infrastructure

Provision AWS infrastructure on AWS using **Terraform**.

## 📖 Overview

This project demonstrates **Infrastructure as Code (IaC)** by provisioning the following AWS resources:

- VPC
- Public Subnets
- Internet Gateway
- Route Tables
- Security Groups
- EC2 Instances
- Application Load Balancer (ALB)
- Amazon S3 Bucket

## 🏗️ Architecture

![Architecture](architecture_diagram.png)

---

## ⚙️ Prerequisites

- Terraform
- AWS CLI
- AWS Account
- Configured AWS Credentials

## ⚠️ Important

Update the S3 bucket name before deployment. S3 bucket names must be **globally unique**.

```hcl
bucket = "your-unique-bucket-name"
```

---

## 🚀 Deploy

```bash
git clone https://github.com/ThanujKularathna/terraform-aws-infrastructure-01.git

cd terraform-aws-infrastructure-01

terraform init
terraform plan
terraform apply
```

To remove the infrastructure:

```bash
terraform destroy
```

---

## 🛠️ Technologies

- Terraform
- AWS
- EC2
- VPC
- S3
- Application Load Balancer (ALB)
