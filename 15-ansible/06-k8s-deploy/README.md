# Automate Kubernetes deployment

`deploy-k8s.yaml` uses the `kubernetes.core.k8s` module: creates a namespace then applies `nginx-config.yaml` into it.

```bash
ansible-galaxy collection install kubernetes.core
ansible-playbook deploy-k8s.yaml
```

(the EKS cluster in the demo is created with Terraform; kubeconfig comes from `aws eks update-kubeconfig`.)
