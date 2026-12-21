# CD: deploy to EKS from Jenkins

On the Jenkins server:

```bash
# kubectl + aws-iam-authenticator
curl -o kubectl https://s3.us-west-2.amazonaws.com/amazon-eks/1.30.0/2024-05-12/bin/darwin/amd64/kubectl
chmod +x kubectl && sudo mv kubectl /usr/local/bin/

# kubeconfig for the cluster
aws eks update-kubeconfig --name my-cluster --region eu-central-1

# Jenkins: AWS credentials (aws-credentials id) + kubeconfig creds
```

The pipeline uses the AWS credentials binding, applies the deployment and waits for the rollout.
