# AWS Primary Banking Cloud Foundation

Terraform-based reference implementation of a secure, multi-AZ AWS foundation for a fictional Nepalese commercial bank. This is a portfolio and learning project, not a production banking deployment or a claim of NRB compliance.

## Objectives
- Multi-AZ VPC with public, private application, and isolated data subnets
- Private EKS cluster with managed node groups
- IAM least-privilege patterns, encryption, logging, and security groups
- CloudWatch observability and AWS Backup foundation
- Cross-region DR design documentation and recovery runbook
- CI validation for Terraform formatting, validation, and security scanning

## Architecture
```mermaid
flowchart TB
  U[Customers / Branches] --> EDGE[Route 53 / CloudFront / WAF]
  EDGE --> ALB[Public ALB]
  ALB --> EKS[Private EKS Cluster]
  EKS --> APP[Private Application Subnets]
  APP --> DATA[Isolated Data Subnets]
  APP --> OBS[CloudWatch / Central Logs]
  DATA --> BK[Encrypted Backup Vault]
  BK -. Cross-region copy .-> DR[DR Region: Recovery Foundation]
  DC[Bank Primary DC] <-->|Site-to-Site VPN / Direct Connect| TGW[Transit Gateway]
  TGW --> APP
```

## Repository status
Initial foundation scaffold. The first implementation milestone covers networking, EKS, observability, backup, and validation. DR resources are documented as a controlled recovery pattern; cross-region failover is not automatic until tested and approved.

## Safety and cost
Do not use real customer data, production credentials, payment keys, or real banking identifiers. `terraform apply` creates billable AWS resources. Review the plan, set a budget, and destroy lab resources after testing. Never commit state files, `.tfvars` containing secrets, kubeconfig, or credentials.

## Prerequisites
- Terraform >= 1.6
- AWS CLI v2 with a dedicated non-production account/profile
- kubectl and helm (for later Kubernetes validation)
- An AWS region and a unique resource name

## Quick start
```bash
cd environments/dev
cp terraform.tfvars.example terraform.tfvars
aws configure --profile banking-lab
export AWS_PROFILE=banking-lab
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan
# Apply only after reviewing the plan and expected cost.
terraform apply tfplan
```

## Planned modules
`modules/network`, `modules/eks`, `modules/security`, `modules/observability`, `modules/backup`.

## Governance
Use issue -> feature branch -> tests -> pull request -> review -> merge. Require independent review for security-sensitive changes. This repository is an educational reference architecture; regulatory applicability must be confirmed against current Nepal Rastra Bank directives, contractual obligations, and legal advice.
