# Verification status

This document keeps portfolio claims separate from deployment claims.

## Implemented in code

- Reusable `vpc`, `alb` and `ec2-asg` modules.
- Shared module calls in both `environments/dev` and `environments/prod`.
- Public ALB, private application subnets, NAT egress and encrypted EC2 root
  volumes.
- ALB-only ingress to the application security group.
- IMDSv2 required on the EC2 launch template.
- SSM-managed instance role and environment outputs.

## Static checks

Run these checks locally or in CI:

```bash
terraform fmt -check -recursive
terraform -chdir=environments/dev init -backend=false
terraform -chdir=environments/dev validate
terraform -chdir=environments/prod init -backend=false
terraform -chdir=environments/prod validate
```

These checks do not prove that AWS resources were deployed.

Verified locally with Terraform 1.6.6 and AWS provider 5.100.0:
formatting and validation passed for both dev and prod.

## Dev plan evidence

A credentialed dev plan succeeded with **28 to add, 0 to change, 0 to destroy**.
The configured S3 backend bucket did not exist, so the plan used an isolated
temporary copy with a local backend and empty state. This is a new-stack plan;
it does not establish that the account has no existing matching resources.
The repository's backend configuration was preserved. No apply was run.

## AWS deployment evidence

No deployment or AWS console verification is claimed. Never commit credentials,
state files or raw plan files. A remote backend must be provisioned separately
before using the checked-in S3 backend configuration.
