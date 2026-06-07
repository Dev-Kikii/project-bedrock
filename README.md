# Project Bedrock - InnovateMart EKS Deployment

> AltSchool of Cloud Engineering Karatu 2025 - Third Semester Capstone Project
> **Student ID:** ALT/SOE/025/3622

## Overview

This project provisions a production-grade Amazon EKS cluster running the AWS Retail Store Sample Application. The infrastructure is fully automated using Terraform, with managed AWS data services (RDS, DynamoDB), CI/CD pipeline, observability, and serverless event-driven components.

## Architecture

```
                        [Internet]
                            |
                    [ALB (Ingress)]
                            |
                    [EKS Cluster]
                   /      |      \
              [UI]  [Orders]  [Catalog]  [Carts]  [Checkout]  [Assets]
               |       |         |         |         |          |
           [RDS]    [RDS]     [RDS]   [DynamoDB]  [Redis]    [S3]
         (MySQL)  (MySQL)  (PostgreSQL)
```

## Project Structure

```
project-bedrock/
├── terraform/                    # Infrastructure as Code
│   ├── modules/
│   │   ├── vpc/                 # VPC, subnets, NAT, IGW
│   │   ├── eks/                 # EKS cluster, node groups, IRSA
│   │   ├── iam/                 # IAM users, policies
│   │   ├── rds/                 # MySQL & PostgreSQL RDS
│   │   ├── dynamodb/            # DynamoDB tables
│   │   ├── s3-lambda/           # S3 bucket & Lambda function
│   │   └── observability/       # CloudWatch logging
│   ├── backend.tf               # Remote state (S3)
│   ├── main.tf                  # Root module composition
│   ├── outputs.tf               # Terraform outputs
│   ├── providers.tf             # Provider configuration
│   └── variables.tf             # Input variables
├── kubernetes/                   # K8s manifests (backup)
├── lambda/                       # Lambda source code
│   └── asset_processor/
│       ├── index.py
│       └── lambda.zip
├── .github/
│   └── workflows/
│       └── terraform.yml        # CI/CD pipeline
├── grading.json                  # Generated for grading
└── README.md                     # This file
```

## Prerequisites

- [AWS CLI](https://docs.aws.amazon.com/cli/latest/userguide/install-cliv2.html) configured
- [Terraform](https://developer.hashicorp.com/terraform/downloads) >= 1.0
- [kubectl](https://kubernetes.io/docs/tasks/tools/)
- [Helm](https://helm.sh/docs/intro/install/)
- AWS Account with appropriate permissions

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/project-bedrock.git
cd project-bedrock
```

### 2. Initialize Terraform

```bash
cd terraform
terraform init
```

### 3. Deploy Infrastructure

```bash
terraform plan
terraform apply
```

This will take approximately 15-20 minutes to complete.

### 4. Configure kubectl

```bash
aws eks update-kubeconfig --region us-east-1 --name project-bedrock-cluster
```

### 5. Verify Deployment

```bash
# Check nodes
kubectl get nodes

# Check pods
kubectl get pods -n retail-app

# Check ingress (ALB)
kubectl get ingress -n retail-app
```

### 6. Access the Application

Get the ALB URL:
```bash
kubectl get ingress retail-app-ingress -n retail-app -o jsonpath='{.status.loadBalancer.ingress[0].hostname}'
```

Open the URL in your browser. The Retail Store app should be accessible.

## CI/CD Pipeline

The GitHub Actions workflow automatically:
- Runs `terraform plan` on Pull Requests (posts output as PR comment)
- Runs `terraform apply` on pushes to `main`
- Generates and commits `grading.json`

### Setup GitHub Secrets

Go to **Settings > Secrets and Variables > Actions** and add:

| Secret | Description |
|--------|-------------|
| `AWS_ACCESS_KEY_ID` | Your AWS access key |
| `AWS_SECRET_ACCESS_KEY` | Your AWS secret key |
| `AWS_REGION` | `us-east-1` |

## Grading Credentials

| Field | Value |
|-------|-------|
| IAM User | `bedrock-dev-view` |
| Console URL | `https://YOUR_ACCOUNT_ID.signin.aws.amazon.com/console` |
| Access Key ID | (from Terraform output) |
| Secret Access Key | (from Terraform output) |

Get credentials:
```bash
cd terraform
terraform output dev_user_access_key_id
terraform output dev_user_secret_access_key
```

## Verification Commands

### Test Developer Access
```bash
# Configure dev user profile
aws configure --profile bedrock-dev
# Enter the dev Access Key ID and Secret Access Key

# Test read access (should work)
kubectl get pods -n retail-app

# Test delete access (should FAIL)
kubectl delete pod <pod-name> -n retail-app
```

### Test S3 Lambda Trigger
```bash
aws s3 cp test-file.txt s3://bedrock-assets-alt-soe-025-3622/ --profile bedrock-dev

# Check Lambda logs
aws logs tail /aws/lambda/bedrock-asset-processor --follow
```

### Check CloudWatch Logs
```bash
# Control plane logs
aws logs describe-log-groups --log-group-name-prefix /aws/eks/

# Container logs
aws logs describe-log-groups --log-group-name-prefix /aws/containerinsights/
```

## Resource Naming Summary

| Resource | Name |
|----------|------|
| AWS Region | `us-east-1` |
| EKS Cluster | `project-bedrock-cluster` |
| VPC Name Tag | `project-bedrock-vpc` |
| App Namespace | `retail-app` |
| IAM Dev User | `bedrock-dev-view` |
| S3 Bucket | `bedrock-assets-alt-soe-025-3622` |
| Lambda Function | `bedrock-asset-processor` |
| Resource Tag | `Project: karatu-2025-capstone` |

## Cost Management

**Estimated costs when running:**

| Resource | Monthly Cost |
|----------|-------------|
| EKS Control Plane | ~$73 |
| 2x t3.medium nodes | ~$60 |
| NAT Gateway | ~$32 |
| 2x RDS db.t3.micro | ~$26 |
| ALB | ~$16 |
| DynamoDB (on-demand) | ~$0-5 |
| S3 + Lambda | ~$1 |
| **Total** | **~$210-215/month** |

### To Reduce Costs

```bash
# Scale EKS nodes to minimum
aws eks update-nodegroup-config \
  --cluster-name project-bedrock-cluster \
  --nodegroup-name project-bedrock-cluster-nodes \
  --scaling-config minSize=1,maxSize=1,desiredSize=1

# Stop RDS instances (via AWS Console)
```

## Cleanup

**WARNING: This will destroy all resources and data!**

```bash
cd terraform
terraform destroy
```

Also manually delete:
- S3 bucket contents (Terraform state bucket)
- CloudWatch Log Groups (if retained)

## Troubleshooting

| Issue | Solution |
|-------|----------|
| Nodes not joining cluster | Check IAM roles, security groups, aws-auth ConfigMap |
| Pods stuck in `Pending` | Check node capacity, taints, resource requests |
| ALB not created | Verify ALB controller pod is running in kube-system |
| RDS connection refused | Check security group rules, verify private subnet routing |
| Lambda not triggered | Verify S3 notification and Lambda permissions |
| `terraform init` fails | Check AWS credentials and S3 bucket name in backend.tf |

## Deliverables Checklist

- [x] All resources tagged with `Project: karatu-2025-capstone`
- [x] Public GitHub repository with source code
- [x] Architecture diagram (see `architecture-diagram.png`)
- [x] Deployment guide (this README)
- [x] `grading.json` generated via `terraform output -json`
- [x] `bedrock-dev-view` credentials documented

## Author

**AltSchool of Cloud Engineering - Karatu 2025**
- Student ID: ALT/SOE/025/3622
- Capstone Project: Project Bedrock
- Company: InnovateMart Inc.
- Role: Cloud DevOps Engineer

---

**Note:** Remember to tear down resources when not actively working to avoid unnecessary AWS charges.
