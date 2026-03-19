# Day 3 — Deploying a Web Server with Terraform

Part of the **30-Day Terraform Challenge**. This project provisions a fully functional web server on AWS EC2 using Terraform — no clicking, no console, just code.

---

## What Was Built

- An **EC2 instance** (Amazon Linux 2, t2.micro) running Apache HTTP Server
- A **Security Group** allowing HTTP (port 80) and SSH (port 22) inbound traffic
- A custom **HTML page** served on the instance, styled and deployed via user data
- **Outputs** for the public IP and website URL after apply

---

## Infrastructure Overview

| Resource | Details |
|---|---|
| Provider | AWS — us-east-1 |
| Instance Type | t2.micro |
| AMI | ami-0c02fb55956c7d316 (Amazon Linux 2) |
| Security Group | HTTP :80, SSH :22, All outbound |
| Web Server | Apache (httpd) |
| Public IP | 34.228.16.167 |
| Website URL | http://34.228.16.167 |

---

## Project Structure

```
day_3/
├── main.tf               # Provider, Security Group, EC2 instance, Outputs
├── terraform.tfstate     # Terraform state file
├── .terraform.lock.hcl   # Provider lock file
└── images/
    ├── terraform-init.png
    ├── terraform-fmt&validate.png
    ├── terraform-plan.png
    ├── terraform-apply.png
    ├── terraform-output.png
    ├── terraform-destroy.png
    └── first-web-server.jpeg
```

---

## Steps Taken

### 1. terraform init
Initialized the working directory and downloaded the AWS provider plugin.

![terraform init](images/terraform-init.png)

### 2. terraform fmt & validate
Formatted the code and validated the configuration for syntax errors.

![terraform fmt and validate](images/terraform-fmt&validate.png)

### 3. terraform plan
Previewed the resources Terraform would create before applying.

![terraform plan](images/terraform-plan.png)

### 4. terraform apply
Provisioned the EC2 instance and security group on AWS.

![terraform apply](images/terraform-apply.png)

### 5. terraform output
Retrieved the public IP and website URL of the deployed server.

![terraform output](images/terraform-output.png)

### 6. Live Web Server
The web server running and accessible in the browser.

![first web server](images/first-web-server.jpeg)

### 7. terraform destroy
Tore down all provisioned resources cleanly — EC2 instance and security group deleted from AWS.

![terraform destroy](images/terraform-destroy.png)

---

## Key Concepts Covered

- Writing a Terraform provider block
- Creating AWS resources (EC2 + Security Groups) with HCL
- Using `user_data` to bootstrap a web server on launch
- Resource dependencies (`vpc_security_group_ids` referencing the security group)
- Terraform outputs to expose infrastructure values
- The core Terraform workflow: `init → fmt → validate → plan → apply → destroy`

---

## How to Deploy

```bash
# Configure AWS credentials
aws configure

# Initialize Terraform
terraform init

# Preview changes
terraform plan

# Deploy
terraform apply -auto-approve
```

## How to Destroy

```bash
terraform destroy -auto-approve
```

---

*By Belinda Ntinyari — Day 3 of the 30-Day Terraform Challenge*
