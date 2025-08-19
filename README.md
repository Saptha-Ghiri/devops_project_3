# 🚀 Terraform Project – EC2 + Flask Deployment with S3 Backend

This project provisions an **AWS EC2 instance**, configures a **Flask app deployment**, sets up a **Security Group**, and creates an **S3 bucket** using Terraform.

---

## 📌 Features
- **Security Group** allowing:
  - SSH (22)
  - HTTP (80)
  - Custom Port (8080)
- **EC2 Instance** with:
  - Amazon Linux 2 AMI (`t2.micro`)
  - Security Group attached
  - IAM Role (`s3_access_role`)
  - Flask App auto-deployed from GitHub repo
- **S3 Bucket** for backend storage
- **Outputs**:
  - Public IP
  - Public DNS

---

## 📂 File Structure
```
.
├── main.tf        # Terraform configuration file
└── README.md      # Project documentation
```

---

## ⚙️ Prerequisites
- Install [Terraform](https://developer.hashicorp.com/terraform/downloads)
- Install AWS CLI & configure credentials:
  ```bash
  aws configure
  ```
- Ensure you have an **EC2 Key Pair** named `demo_website_key`
- IAM Role named `s3_access_role` with required permissions

---

## 🚀 Deployment Steps

1️⃣ **Initialize Terraform**
```bash
terraform init
```

2️⃣ **Validate the configuration**
```bash
terraform validate
```

3️⃣ **Plan the infrastructure**
```bash
terraform plan
```

4️⃣ **Apply the configuration**
```bash
terraform apply -auto-approve
```

5️⃣ **Check Outputs**
```bash
terraform output
```

---

## 📡 Accessing the Flask App
Once the instance is up, you can access the Flask app using:

- Public IP → `http://<public-ip>:8080`
- Public DNS → `http://<public-dns>:8080`

---

## 🧹 Cleanup
To destroy the resources:
```bash
terraform destroy -auto-approve
```

---

## 📝 Notes
- Ensure your GitHub repo `Saptha-Ghiri/devops_project_2` contains a Flask app with `requirements.txt` and `app.py`.
- Update the **AMI ID** in `main.tf` if required for your AWS region.

---

✅ This setup is great for **DevOps beginners** to practice Terraform with AWS EC2 + Flask + S3.
