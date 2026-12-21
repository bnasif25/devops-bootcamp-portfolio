# Automate node.js application deployment

`deploy-node.yaml` runs in three plays: install nodejs/npm, create the linux user that owns the app, then unpack the node app, `npm install` and start it.

```bash
ansible-playbook -i hosts.ini deploy-node.yaml
```

needs the app archive (`nodejs-app-1.0.0.tgz`) copied next to the playbook (from the course's nodejs-app repo).
