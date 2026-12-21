# Create an EKS cluster with eksctl

```bash
eksctl create cluster -f cluster.yaml
```

what eksctl sets up for you: the VPC (CloudFormation stack), IAM roles, control plane, the managed node group, autoscaling.

by hand (what the demo goes through, and what eksctl does under the hood):

- IAM roles for the cluster and the node group
- VPC CloudFormation template for the worker nodes
- EKS control plane
- node group attached to the cluster
- autoscaling of the worker nodes (min/max on the node group)
- deploy a sample app: `kubectl apply -f ...`

using it:

```bash
aws eks update-kubeconfig --name my-cluster --region eu-central-1
kubectl get nodes
eksctl delete cluster -f cluster.yaml
```
