# EKS cluster with Fargate profile

1. Create the Fargate pod execution IAM role (`AmazonEKSFargatePodExecutionRolePolicy` attached).
2. Create the cluster with the Fargate profile:

```bash
eksctl create cluster -f fargate-cluster.yaml
```

3. Deploy a sample app:

```bash
kubectl apply -f https://raw.githubusercontent.com/kubernetes-sigs/metrics-server/master/manifests/base/...
kubectl run nginx --image=nginx
kubectl get pods -o wide   # the pod runs on a fargate node
```
