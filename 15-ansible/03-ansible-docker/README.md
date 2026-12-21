# Ansible & Docker

`deploy-docker.yaml`: installs docker + compose, creates the linux user, copies `docker-compose.yaml` to the server and starts the containers.

```bash
ansible-playbook -i hosts.ini deploy-docker.yaml
```

the terraform part (create the EC2 instance first) is in [04-ansible-terraform](../04-ansible-terraform/).
