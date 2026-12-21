# Deploy an app from a private registry

The image lives in a private registry (the demo uses AWS ECR — the app built in the AWS/Jenkins modules). Kubernetes needs a registry secret to pull it.

## Create the pull secret

From the ECR login password:

```bash
kubectl create secret docker-registry my-registry-key \
  --docker-server=<aws-account-id>.dkr.ecr.us-east-1.amazonaws.com \
  --docker-username=AWS \
  --docker-password=$(aws ecr get-login-password --region us-east-1)
```

Or from an existing docker `config.json`:

```bash
kubectl create secret generic my-registry-key \
  --from-file=.dockerconfigjson=$HOME/.docker/config.json \
  --type=kubernetes.io/dockerconfigjson
```

## Deploy

```bash
kubectl apply -f my-app-deployment.yaml
kubectl get pod
kubectl describe pod <pod-name>      # pull events
```

The deployment has `imagePullSecrets: [my-registry-key]`, so the kubelet uses the secret when pulling `<aws-account-id>.dkr.ecr.us-east-1.amazonaws.com/my-app:1.0`.

Related: `kubectl create secret docker-registry --help`.
