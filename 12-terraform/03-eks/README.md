# Terraform & AWS EKS

`main.tf` uses the community modules: `terraform-aws-modules/vpc/aws` for the network and `terraform-aws-modules/eks/aws` for the cluster + managed node group.

```bash
terraform init
terraform apply
aws eks update-kubeconfig --name myapp-eks-cluster --region eu-central-1
kubectl get nodes
```
