# Terraform — EC2 instance for the status checks

`main.tf` creates the EC2 instance (the `entry-script.sh` installs nginx at boot), `providers.tf` pins the AWS provider.

```bash
terraform init
terraform plan
terraform apply
```

`create-vpc.py` is the boto3 version that creates the VPC.
