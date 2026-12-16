# Terraform AWS Infrastructure

Portfolio project showcasing reusable Terraform modules and a small, reviewable
AWS application stack built during AWS SAA-C03 certification study.

## MVP architecture

The first implemented path is intentionally small and end-to-end:

```mermaid
flowchart LR
  Internet --> ALB[Public ALB]
  ALB --> TG[Target Group :8080]
  TG --> ASG[Private EC2 Auto Scaling Group]
  ASG --> NAT[NAT Gateway]
  NAT --> IGW[Internet Gateway]
  subgraph VPC
    ALB
    TG
    ASG
    NAT
  end
```

Both environments call the same `vpc`, `alb` and `ec2-asg` modules. They differ
only in CIDR ranges, capacity and environment tags.

The remaining service directories are intentionally roadmap items. They are not
included in the MVP plan until their implementation and verification evidence
are available.

## Structure

```
terraform-aws-infrastructure/
├── modules/
│   ├── vpc/            # Week 4: VPC, subnets, NAT GW, IGW
│   ├── ec2-asg/        # Week 1-2: EC2, Launch Template, ASG, IAM
│   ├── alb/            # Week 2: ALB, target groups, listeners
│   ├── rds/            # Week 2: RDS Multi-AZ
│   ├── s3-cloudfront/  # Week 3: S3 + CloudFront + OAC
│   ├── route53/        # Week 5: hosted zones + routing policies
│   ├── lambda-apigw/   # Week 6: Lambda + API Gateway
│   ├── sqs-sns/        # Week 7: SQS + SNS
│   └── security/       # Week 9: KMS + WAF + CloudWatch alarms
├── environments/
│   ├── dev/            # Dev environment
│   └── prod/           # Prod environment
├── SECURITY.md
└── CLAUDE.md
```

## Usage

Each environment is independently configured and uses remote state stored in S3
with DynamoDB locking. The backend bucket/table must already exist; no backend
resources are created by this repository.

```bash
cd environments/dev
terraform init
terraform plan

# Only after reviewing the plan:
terraform apply
terraform destroy   # Always destroy after testing to avoid charges
```

For a local syntax/validation check that does not contact AWS or the remote
backend:

```bash
terraform fmt -check -recursive
cd environments/dev
terraform init -backend=false
terraform validate
cd ../prod
terraform init -backend=false
terraform validate
```

The first MVP uses one NAT Gateway per environment to keep the private subnet
architecture functional. NAT Gateway and ALB charges can apply; use `plan`
first and destroy test resources after verification.

## Verification status

See [`docs/verification-status.md`](docs/verification-status.md) for the exact
boundary between implemented code, static validation and AWS deployment evidence.

## Author

Tran Phu Hung (hungtp-runner) — transitioning from SysAdmin to DevOps Engineer.
