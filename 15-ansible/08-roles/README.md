# Structure playbooks with Ansible Roles

The same docker deploy split into roles:

```
site.yaml
roles/
  docker/tasks/main.yaml      install docker + start the service
  app/tasks/main.yaml         create app dir, copy compose file, start containers
  app/files/docker-compose.yaml
```

```bash
ansible-playbook site.yaml
```
