# Nexus docker hosted repository

Push the app image to a docker repo on Nexus instead of Docker Hub.

## Nexus side

1. Settings → Repositories → Create repository → **docker (hosted)**
   - name `docker-hosted`
   - HTTP: enabled, port `8082`
2. Security → Roles → new role `docker-repo` with privileges:
   - `nx-repository-view-docker-docker-hosted-read`
   - `nx-repository-view-docker-docker-hosted-add`
   - `nx-repository-view-docker-docker-hosted-edit`
   - `nx-repository-view-docker-docker-hosted-delete`
3. Security → Users → new user `docker-repo-user` with that role

## Docker host side

Nexus serves the registry over plain http, so Docker has to be told that's allowed. On Docker Desktop: Settings → Docker Engine → add to `daemon.json`:

```json
{
  "insecure-registries": ["<droplet-ip>:8082"]
}
```

## Push

```bash
docker login <droplet-ip>:8082

docker tag my-app:1.0 <droplet-ip>:8082/my-app:1.0
docker push <droplet-ip>:8082/my-app:1.0
```

The image then shows up in Nexus under Repositories → docker-hosted.
