# Terraform — automate AWS infrastructure

`main.tf` builds: VPC, subnet, route table, internet gateway, security group (22 + 8080) and an EC2 instance.

```bash
terraform init
terraform plan
terraform apply
```

Destroy when done: `terraform destroy`.
