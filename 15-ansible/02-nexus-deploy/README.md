# Automate Nexus deployment

`deploy-nexus.yaml` does the whole droplet setup: java + net-tools, download/unpack nexus, create the nexus user, systemd unit, then wait for 8081 and check it with the uri module.

```bash
ansible-playbook -i hosts.ini deploy-nexus.yaml
```

inventory (same shape as 01):

```
[nexus_server]
<droplet-ip> ansible_user=root
```
