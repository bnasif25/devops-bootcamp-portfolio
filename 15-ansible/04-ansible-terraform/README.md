# Ansible integration in Terraform

`main.tf` creates the EC2 instance and then runs the playbook from `03-ansible-docker` against it with a `local-exec` provisioner:

```hcl
provisioner "local-exec" {
  command = "sleep 30 && ansible-playbook --inventory ${self.public_ip}, --private-key ${var.ssh_private_key_file} --user ubuntu deploy-docker.yaml"
}
```

```bash
terraform init && terraform apply
```
