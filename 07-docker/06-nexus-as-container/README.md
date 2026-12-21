# Run Nexus as a docker container

## Droplet (course demo)

Create an Ubuntu droplet and open port 8081 in the firewall, then:

```bash
ssh root@<droplet-ip>
apt update && apt install -y docker.io
docker run -d -p 8081:8081 --name nexus sonatype/nexus3
```

## With compose (this folder)

```bash
docker compose up -d
```

- UI: http://localhost:8081
- initial admin password: `docker exec nexus cat /nexus-data/admin.password`

Same Nexus as in `04-nexus-docker-repo` — that docker hosted repo is created in this UI.
