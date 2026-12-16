# Security

## Credentials

- No real AWS credentials are stored in this repository.
- Use AWS CLI named profiles or `TF_VAR_` environment variables for sensitive values.
- `terraform.tfvars` contains non-sensitive defaults only.
- `terraform.tfvars.example` is the committed template — copy it and fill in your values locally.

## State Files

- Remote state is stored in an S3 bucket with server-side encryption enabled.
- State locking is handled by DynamoDB.
- `.tfstate` files are gitignored and must never be committed.

## Secrets

- Sensitive outputs (e.g., RDS passwords, KMS key ARNs) are marked `sensitive = true`.
- Pass secrets via `TF_VAR_<name>` environment variables, not in `.tfvars` files.
