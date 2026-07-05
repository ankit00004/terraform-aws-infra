# terraform-aws-infra

Infrastructure as Code (IaC) for SmartDiag production environment on AWS using Terraform.

## What this provisions

| Resource | Module | Purpose |
|----------|--------|---------|
| VPC + Subnets + IGW | `modules/vpc` | Isolated network, 2 public subnets across AZs |
| EC2 instance | `modules/ec2` | App server (Ubuntu, Docker pre-installed) |
| S3 bucket | `modules/s3` | Model artifact storage (encrypted, versioned, private) |
| IAM role + profile | `modules/iam` | EC2 → S3 least-privilege access |

## Remote State

Terraform state is stored in S3 with encryption enabled — prevents state file conflicts in team environments.

## Usage

```bash
cd envs/prod

# Initialise (downloads providers, configures backend)
terraform init

# Preview changes
terraform plan -var="ami_id=ami-0xyz" -var="key_name=my-key"

# Apply
terraform apply -var="ami_id=ami-0xyz" -var="key_name=my-key"

# Destroy (careful)
terraform destroy
```

## Module structure

```
modules/
  vpc/    — VPC, subnets, IGW, route tables
  ec2/    — Security group, EC2 instance, user_data (Docker install)
  s3/     — Artifact bucket (versioning, SSE, public access blocked)
  iam/    — Role, policy (S3 access), instance profile
envs/
  prod/   — Production root module, S3 backend
```

## Security decisions

- S3 bucket: public access fully blocked, AES256 encryption, versioning on
- EC2: encrypted root volume, non-default security group, SSH restricted by CIDR
- IAM: least-privilege — EC2 only gets s3:GetObject/PutObject/ListBucket on its own bucket
