# AWS CLI commands

## install + configure

```bash
# macOS
brew install awscli
aws configure
```

## key pair

```bash
aws ec2 create-key-pair --key-name MyKeyPair --query 'KeyMaterial' --output text > MyKeyPair.pem
chmod 400 MyKeyPair.pem
```

## security group

```bash
aws ec2 create-security-group --group-name my-sg --description "my security group"

aws ec2 authorize-security-group-ingress --group-name my-sg --protocol tcp --port 22 --cidr 0.0.0.0/0
aws ec2 authorize-security-group-ingress --group-name my-sg --protocol tcp --port 8080 --cidr 0.0.0.0/0
```

## EC2 instance

```bash
aws ec2 run-instances \
  --image-id ami-0a1ee2fb28fe05df3 \
  --instance-type t2.micro \
  --key-name MyKeyPair \
  --security-groups my-sg

aws ec2 describe-instances
aws ec2 describe-instances --filters "Name=instance-state-name,Values=running"
aws ec2 stop-instances --instance-ids <instance-id>
aws ec2 terminate-instances --instance-ids <instance-id>
```

## IAM

```bash
aws iam create-group --group-name my-group
aws iam create-user --user-name my-user
aws iam add-user-to-group --user-name my-user --group-name my-group

aws iam create-policy --policy-name my-policy --policy-document file://policy.json
aws iam attach-group-policy --group-name my-group --policy-arn arn:aws:iam::<account-id>:policy/my-policy

aws iam list-users
aws iam list-groups
```

## browse resources

```bash
aws ec2 describe-vpcs
aws ec2 describe-subnets
aws ec2 describe-security-groups
aws ec2 describe-volumes
```
