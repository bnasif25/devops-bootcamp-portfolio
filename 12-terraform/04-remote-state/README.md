# Shared remote state on S3

```hcl
terraform {
  backend "s3" {
    bucket = "myapp-terraform-state"
    key    = "infra/terraform.tfstate"
    region = "eu-central-1"
  }
}
```

setup:

```bash
aws s3api create-bucket --bucket myapp-terraform-state --region eu-central-1
# (dynamodb table for state locking in the demo)
aws dynamodb create-table --table-name terraform-locks \
  --attribute-definitions AttributeName=LockID,AttributeType=S \
  --key-schema AttributeName=LockID,KeyType=HASH \
  --billing-mode PAY_PER_REQUEST
```

then:

```bash
terraform init     # asks to copy local state to the bucket
terraform apply
```

the state file is now in S3 and every machine sharing this config sees the same state.
