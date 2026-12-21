# Push a docker image to Amazon ECR

```bash
# create the private registry on AWS
aws ecr create-repository --repository-name my-app --region eu-central-1

# login
aws ecr get-login-password --region eu-central-1 \
  | docker login --username AWS --password-stdin <account-id>.dkr.ecr.eu-central-1.amazonaws.com

# tag + push
docker tag my-app:1.0 <account-id>.dkr.ecr.eu-central-1.amazonaws.com/my-app:1.0
docker push <account-id>.dkr.ecr.eu-central-1.amazonaws.com/my-app:1.0
```

the repo URL ends up in the Jenkinsfile image name (`<account-id>.dkr.ecr.eu-central-1.amazonaws.com/my-app:1.0`).
