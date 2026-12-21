# Nexus setup — repositories, role, user

After the first login (admin / the password from `admin.password`) — newer Nexus versions show a EULA/onboarding wizard first, click through it before anything else works:

## Repositories

Settings → Repositories → Create repository → **maven2 (hosted)**:

| name | version policy | deployment policy |
|---|---|---|
| maven-releases | Release | Disable redeploy |
| maven-snapshots | Snapshot | Allow redeploy |

## Role + user

- Security → Roles → new role `nexus-dev-role`, privileges for the two repos:
  - `nx-repository-view-maven2-maven-releases-*`
  - `nx-repository-view-maven2-maven-snapshots-*`
- Security → Users → new user `repo-user` with that role

The gradle and maven builds authenticate with `repo-user`.

## Local Nexus for testing

Same thing as a container:

```bash
docker run -d --name nexus -p 8081:8081 sonatype/nexus3
docker exec nexus cat /nexus-data/admin.password
```

UI on http://localhost:8081.
