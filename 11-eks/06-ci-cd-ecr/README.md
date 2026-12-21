# Complete CI/CD pipeline with EKS and AWS ECR

Same pipeline as the DockerHub one, but the image goes to ECR:

```bash
aws ecr create-repository --repository-name my-app --region eu-central-1
```

- the EC2/Jenkins node needs `aws ecr get-login-password` (AWS credentials on Jenkins)
- the image name becomes `<account-id>.dkr.ecr.eu-central-1.amazonaws.com/my-app:<build>`
- deployment needs the ECR pull secret: `kubectl create secret docker-registry my-registry-key --docker-server=... --docker-username=AWS --docker-password=$(aws ecr get-login-password)`
