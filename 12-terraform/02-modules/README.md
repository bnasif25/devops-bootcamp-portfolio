# Modularize the terraform project

same resources as 01, split into modules:

```
modules/
  vpc/   vpc, subnet, internet gateway, route table
  sg/    security group
  ec2/   ec2 instance
```

root `main.tf` just calls them with the outputs of the vpc module as inputs.

```bash
terraform init
terraform validate
terraform plan
```
